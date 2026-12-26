#!/bin/bash

# ============================================
# Checks if all important Services are active.
# ============================================

. /cloud/scripts/utils/includes.sh

readonly SERVICES="/cloud/scripts/utils/services/services.list"

while read service || [ -n "$service" ]
  do
    status="$(systemctl show -p ActiveState --value "$service")"

    if [ "$status" != "active" ]
    then
      # Capture output AND exit code without triggering set -e
      status_output="<pre>$(service $service status 2>&1 || true)</pre>"

      mail_heading_error="<h4 style='color: $TEXT_DANGER;'>$service is currently not active:</h4>"
      mail_heading_attempt="<h4 style='color: $TEXT_INFO;'>Starting $service:</h4>"

      if start_output=$(systemctl start "$service" 2>&1)
      then
        result="<div>success</div>"
      else
        result="<pre>$start_output</pre>"
      fi

      mail_subject="[fabian-feichter.at] Status of Service - ERROR"
      mail_content="$mail_heading_error$status_output$mail_heading_attempt$result"

      send_mail "$mail_subject" "$mail_content"
    fi
  done < $SERVICES

exit 0