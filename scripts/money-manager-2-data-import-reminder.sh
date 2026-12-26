#!/bin/bash

# ===================================================
# Sends a reminder to import data into Money-Manager.
# ===================================================

. /cloud/scripts/utils/includes.sh

readonly MONEY_MANAGER_IMPORT_URL="https://money2.fabian-feichter.at/import"
readonly ELBA_URL="https://mein.elba.raiffeisen.at/pfp-widgetsystem/#/kontozentrale?konto=AT123636700000026823&service=umsaetze"

mail_heading_elba="<h4 style='color: $TEXT_INFO;'>Export revenues of the previous month from ELBA:</h4>"
mail_info_elba="<a href='$ELBA_URL'>$ELBA_URL</a>"
mail_heading_money_manager="<h4 style='color: $TEXT_INFO;'>Import revenues of the previous month into Money-Manager:</h4>"
mail_info_money_manager="<a href='$MONEY_MANAGER_IMPORT_URL'>$MONEY_MANAGER_IMPORT_URL</a>"

mail_subject="[fabian-feichter.at] Import data into Money-Manager - REMINDER"
mail_content="$mail_heading_elba$mail_info_elba$mail_heading_money_manager$mail_info_money_manager"

send_mail "$mail_subject" "$mail_content"

exit 0