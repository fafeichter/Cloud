#!/bin/bash

# =====================================
# Deploys the PostfixAdmin application.
# =====================================

. /cloud/scripts/utils/includes.sh

readonly APPLICATION="PostfixAdmin"
readonly CONFIG_DIRECTORY="/postfix-admin"
readonly APP_URL="https://mta.fabian-feichter.at"

deploy_docker_app "$CONFIG_DIRECTORY"

send_deploy_success_mail "$APPLICATION" "$APP_URL"

exit 0