#!/bin/bash

# ===================================
# Specifies the Includes for Scripts.
# ===================================

# Exit immediately if any command exits with a non-zero status
set -e

. /cloud/scripts/utils/bash/execute.sh

. /cloud/scripts/utils/mail/.variables
. /cloud/scripts/utils/mail/send_mail.sh

. /cloud/scripts/utils/docker/.variables
. /cloud/scripts/utils/docker/deploy.sh