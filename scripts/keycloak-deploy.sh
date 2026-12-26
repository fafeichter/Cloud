#!/bin/bash

# =================================
# Deploys the Keycloak application.
# =================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Keycloak"
readonly CONFIG_DIRECTORY="/keycloak"
readonly APP_URL="https://iam.fabian-feichter.at/"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0