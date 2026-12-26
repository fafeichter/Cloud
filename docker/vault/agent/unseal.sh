#!/bin/sh

# Unseals Vault after a start with the key from the DigitalOcean Secrets Manager.
# Stops afterwards, so that Vault stays sealed if it is sealed manually in the UI.

readonly TOKEN_FILE="/vault/auth/digitalocean-token"
readonly URL="https://api.digitalocean.com/v2/security/secrets/vault-unseal?region=fra1"

while true
do
  # Exit codes: 0 = unsealed, 1 = not reachable yet, 2 = sealed
  code=0; vault status > /dev/null 2>&1 || code=$?

  [ "$code" -eq 0 ] && exit 0

  if [ "$code" -eq 2 ] && [ -s "$TOKEN_FILE" ]
  then
    key="$(wget -qO- --header "Authorization: Bearer $(cat "$TOKEN_FILE")" "$URL" 2> /dev/null \
      | tr -d '\n' | sed -n 's/.*"UNSEAL_KEY" *: *"\([0-9a-f]*\)".*/\1/p')"

    if [ -n "$key" ]
    then
      printf %s "$key" | vault write sys/unseal key=- > /dev/null || echo "unseal.sh: Vault did not accept the key"
    else
      echo "unseal.sh: could not read the key from the DigitalOcean Secrets Manager"
    fi
  fi

  sleep 5
done