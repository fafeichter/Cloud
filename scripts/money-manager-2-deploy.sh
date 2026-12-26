#!/bin/bash

# ========================================
# Deploys the Money-Manager 2 application.
# ========================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Money-Manager 2"
readonly CONFIG_DIRECTORY="/money-manager"
readonly APP_URL="https://money2.fabian-feichter.at"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0