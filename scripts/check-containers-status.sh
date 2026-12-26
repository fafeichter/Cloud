#!/bin/bash

# ==========================================
# Checks if all important Containers are up.
# ==========================================

. /cloud/scripts/utils/includes.sh

readonly CONTAINERS="/cloud/scripts/utils/docker/containers.list"

while read container || [ -n "$container" ]
  do
    # Capture output AND exit code without triggering set -e
    running=$(docker inspect -f '{{.State.Running}}' "$container" 2>/dev/null || true)

    if [ "$running" != "true" ]
    then
      mail_subject="[fabian-feichter.at] Status of Containers - ERROR"
      mail_content="<h4 style='color: $TEXT_DANGER;'>$container is currently not up</h4>"

      send_mail "$mail_subject" "$mail_content"
    fi
  done < $CONTAINERS

exit 0