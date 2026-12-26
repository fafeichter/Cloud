#!/bin/bash

# ===================================================
# Renews the Let's Encrypt certificate using Certbot.
# ===================================================

. /cloud/scripts/utils/includes.sh

readonly CONFIG_DIRECTORY="/letsencrypt"
readonly SERVICE_NAME_FABIAN_FEICHTER_AT="certbot-fabian-feichter"
readonly SERVICE_NAME_REPARIEREN_STATT_WEGWERFEN_AT="certbot-reparieren-statt-wegwerfen"

run_docker_app "$CONFIG_DIRECTORY" "$SERVICE_NAME_FABIAN_FEICHTER_AT"
run_docker_app "$CONFIG_DIRECTORY" "$SERVICE_NAME_REPARIEREN_STATT_WEGWERFEN_AT"

# Gracefully reload all affected services
execute systemctl reload apache2.service postfix.service dovecot.service

# A reload is not enough here: the certificate files are mounted into the container, and Docker only follows the
# symlinks in /etc/letsencrypt/live to the new files when the container starts
execute docker restart pi-hole-dot-gateway

send_renew_certificate_success_mail

exit 0