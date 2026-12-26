#!/bin/bash

# =============================
# Deploys the Food application.
# =============================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Food"
readonly CONFIG_DIRECTORY="/food"
readonly APP_URL="https://food.fabian-feichter.at/"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0