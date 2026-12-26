#!/bin/bash

# ==================================
# Deploys the Nextcloud application.
# ==================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Nextcloud"
readonly CONFIG_DIRECTORY="/nextcloud"
readonly APP_URL="https://cloud.fabian-feichter.at"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0