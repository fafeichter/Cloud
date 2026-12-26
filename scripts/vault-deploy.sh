#!/bin/bash

# ==============================
# Deploys the Vault application.
# ==============================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Vault"
readonly CONFIG_DIRECTORY="/vault"
readonly APP_URL="https://secrets.fabian-feichter.at"

deploy_docker_app "$CONFIG_DIRECTORY"

# Restart the agent, so that it uses changed templates
docker exec vault pkill -f '^vault agent' || true

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0