#!/bin/bash

# ===================================================
# Deploys the Reparieren Statt Wegwerfen application.
# ===================================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Reparieren Statt Wegwerfen"
readonly CONFIG_DIRECTORY="/reparieren-statt-wegwerfen"
readonly APP_URL="https://reparieren-statt-wegwerfen.at"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0