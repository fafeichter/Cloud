#!/bin/bash

# ========================================
# Deploys the Docker Registry application.
# ========================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Docker Registry"
readonly CONFIG_DIRECTORY="/docker-registry"
readonly APP_URL="https://registry.fabian-feichter.at/v2/_catalog"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0