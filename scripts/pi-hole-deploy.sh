#!/bin/bash

# ================================
# Deploys the Pi-hole application.
# ================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="Pi-hole"
readonly CONFIG_DIRECTORY="/pi-hole"
readonly APP_URL="https://dns.fabian-feichter.at/admin/"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0