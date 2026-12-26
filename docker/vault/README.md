# Vault

Stores all secrets of this server (https://secrets.fabian-feichter.at/ui, method "Userpass"). The Vault Agent runs in
the same container and writes the secrets into the files in `rendered/`. After a start, Vault is unsealed with the key
`vault-unseal` from the DigitalOcean Secrets Manager.

## Secrets

All secrets are located in the engine `secrets/`. All of them have to exist. A value must not contain `'` or a line
break.

## First setup

Run `bash /cloud/docker/vault/setup.sh` as root, then create the secrets in the UI.

## Change a secret

1. Change it in the application itself first (e.g. in MySQL), then in the UI with "Create new version".
2. Wait one minute and run the deploy script of the service. `docker/letsencrypt` and `docker/docker-registry` need no
   deployment.
3. Only for `services/mail`: run `postfix-admin-deploy.sh`, `systemctl reload dovecot postfix` and
   `systemctl restart opendkim`.

## Docker Compose by hand

The deploy scripts load the secrets. Without them, both files have to be specified, otherwise Compose stops with an
error like `required variable FOOD_OPENAI_API_KEY is missing a value`:

```bash
docker compose --env-file .env --env-file ../vault/rendered/docker/food.env up -d
```