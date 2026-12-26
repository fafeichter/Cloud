#!/bin/bash

# ================================================================
# Deploys the Reparieren Statt Wegwerfen - Backoffice application.
# ================================================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Reparieren Statt Wegwerfen - Backoffice"
readonly CONFIG_DIRECTORY="/reparieren-statt-wegwerfen-backoffice"
readonly APP_URL="https://office.fabian-feichter.at"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0