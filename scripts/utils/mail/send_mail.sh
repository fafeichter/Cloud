#!/bin/bash

# =============
# Sends a Mail.
# =============

send_mail() {
  echo "$2" | mail -a "$MAIL_HEADER" -s "$1" "$MAIL_TO"
}

send_deploy_success_mail() {
  mail_subject="[fabian-feichter.at] Deployment of $1 - SUCCESS"
  mail_heading="<h4 style='color: $TEXT_SUCCESS;'>Deployment of $1 was successful</h4>"
  mail_url="<a href='$2'>$2</a>"

  mail_content="$mail_heading$mail_url"

  send_mail "$mail_subject" "$mail_content"
}

send_renew_certificate_success_mail() {
  mail_subject="[fabian-feichter.at] Renewal of Let's Encrypt certificate - SUCCESS"
  mail_heading="<h4 style='color: $TEXT_SUCCESS;'>Certificate was renewed successfully</h4>"
  mail_url="<a href='https://www.ssllabs.com/ssltest/analyze.html?d=fabian%2dfeichter.at&clearCache=on'>SSL Report</a>"

  mail_content="$mail_heading$mail_url"

  send_mail "$mail_subject" "$mail_content"
}