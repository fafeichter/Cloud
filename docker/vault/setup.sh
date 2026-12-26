#!/bin/bash

# ===================================================
# Sets up Vault for the first time. Run once as root.
# ===================================================

set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

vault() { docker exec -i -e VAULT_TOKEN vault vault "$@"; }

[ "$(id -u)" -eq 0 ] || { echo "Please run this script as root."; exit 1; }
[ -z "$(ls -A data 2> /dev/null)" ] || { echo "Vault was already set up here (data/ is not empty). Nothing was changed."; exit 1; }
! docker inspect vault > /dev/null 2>&1 || { echo "A container named 'vault' already exists. Please remove it first."; exit 1; }

for group in vmail postfix opendkim
do
  getent group "$group" > /dev/null || { echo "The group '$group' does not exist."; exit 1; }
done

read -rsp "DigitalOcean API token (scope: only secret:read): " token; echo
read -rsp "New password for the Vault user 'admin' (min. 12 characters): " password; echo
read -rsp "Repeat the password: " password_repeated; echo
[ -n "$token" ] || { echo "The token is empty."; exit 1; }
[ "$password" = "$password_repeated" ] || { echo "The passwords do not match."; exit 1; }
[ "${#password}" -ge 12 ] || { echo "The password is too short."; exit 1; }

# The host services read their files as these groups. New files inherit the group of the directory.
install -d -m 700 auth data
install -d -m 711 rendered
install -d -m 700 rendered/docker rendered/docker-registry rendered/letsencrypt
install -d -m 2750 -g vmail rendered/dovecot
install -d -m 2750 -g postfix rendered/postfix
install -d -m 2750 -g opendkim rendered/opendkim

(umask 077; printf %s "$token" > auth/digitalocean-token)

echo "--> Starting Vault"
docker compose up -d

for _ in $(seq 60)
do
  # Exit code 2 means "sealed", which is expected before the initialization
  code=0; vault status > /dev/null 2>&1 || code=$?
  [ "$code" -eq 2 ] && break
  sleep 1
done
[ "$code" -eq 2 ] || { echo "Vault did not start. See: docker logs vault"; exit 1; }

echo "--> Initializing Vault"
init="$(vault operator init -key-shares=1 -key-threshold=1 -format=json)"
unseal_key="$(python3 -c 'import json, sys; print(json.load(sys.stdin)["unseal_keys_hex"][0])' <<< "$init")"
VAULT_TOKEN="$(python3 -c 'import json, sys; print(json.load(sys.stdin)["root_token"])' <<< "$init")"
export VAULT_TOKEN

cat << EOF

=== Save both values in your password manager NOW ===
Unseal key: $unseal_key
Root token: $VAULT_TOKEN
=====================================================

Now create this secret in the DigitalOcean control panel (Secrets Manager):
  Name:   vault-unseal
  Region: FRA1
  Key:    UNSEAL_KEY
  Value:  the unseal key from above

Waiting until Vault was able to unseal itself with it ...
EOF

# unseal.sh in the container tries it every few seconds, so this also tests the automatic unseal
until vault token lookup > /dev/null 2>&1
do
  sleep 5
done

echo "--> Creating the secrets engine, policies and logins"
vault secrets enable -path=secrets -version=2 kv

vault policy write admin - << 'EOF'
path "*" {
  capabilities = ["create", "read", "update", "delete", "list", "patch", "sudo"]
}
EOF

vault policy write agent - << 'EOF'
path "secrets/data/services/*" {
  capabilities = ["read"]
}
path "secrets/data/docker/*" {
  capabilities = ["read"]
}
EOF

vault auth enable userpass
printf %s "$password" | vault write auth/userpass/users/admin token_policies=admin password=-

# The login of the agent only works from inside of the container
vault auth enable approle
vault write auth/approle/role/agent token_policies=agent token_ttl=1h token_max_ttl=4h \
  secret_id_bound_cidrs=127.0.0.1/32 token_bound_cidrs=127.0.0.1/32

(umask 077
 vault read -field=role_id auth/approle/role/agent/role-id > auth/role-id
 vault write -f -field=secret_id auth/approle/role/agent/secret-id > auth/secret-id)

# Restart the agent, so that it uses its new login
docker exec vault pkill -f '^vault agent' || true

echo
echo "Done. Next: add your secrets (see README.md)."