#!/bin/bash

# ======================================
# Sends a reminder to update the server.
# ======================================

. /cloud/scripts/utils/includes.sh

readonly SHUTDOWN_COMMAND="shutdown"
readonly DIGITALOCEAN_SNAPSHOT_URL="https://cloud.digitalocean.com/droplets/55661678/snapshots?i=f9b911"
readonly UPDATE_COMMAND="sh ~/update.sh"

mail_heading_shutdown="<h4 style='color: $TEXT_INFO;'>Shut down the server:</h4>"
mail_info_shutdown="<code style='background-color: $BACKGROUND_LIGHT;'>$SHUTDOWN_COMMAND</code>"

mail_heading_snapshot="<h4 style='color: $TEXT_INFO;'>Take a live snapshot:</h4>"
mail_info_snapshot="<a href='$DIGITALOCEAN_SNAPSHOT_URL'>$DIGITALOCEAN_SNAPSHOT_URL</a>"

mail_heading_packages="<h4 style='color: $TEXT_INFO'>List of upgradable packages:</h4>"
execute apt-get update
mail_info_packages="<pre>`apt list --upgradable | cut -d '/' -f 1 | tail -n +2`</pre>"

mail_heading_update="<h4 style='color: $TEXT_INFO'>Install packages:</h4>"
mail_info_update="<code style='background-color: $BACKGROUND_LIGHT;'>$UPDATE_COMMAND</code>"

mail_subject="[fabian-feichter.at] Update the Server - REMINDER"
mail_content="$mail_heading_shutdown$mail_info_shutdown$mail_heading_snapshot$mail_info_snapshot$mail_heading_packages$mail_info_packages$mail_heading_update$mail_info_update"

send_mail "$mail_subject" "$mail_content"

exit 0