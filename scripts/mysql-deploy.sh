#!/bin/bash

# ==============================================
# Deploys the MySQL and phpMyAdmin applications.
# ==============================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="MySQL and phpMyAdmin"
readonly CONFIG_DIRECTORY="/mysql"
readonly APP_URL="https://database.fabian-feichter.at"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0