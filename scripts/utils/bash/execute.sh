#!/bin/bash

# ========================
# Executes a Bash Command.
# ========================

execute() {
  # 1. Print the command being executed
  echo "$@"

  # 2. Execute command, capture stdout/stderr, and crucially, SAVE the exit status
  exit_status=0
  output_raw=$("$@" 2>&1) || exit_status=$?

  # 3. Format the output for the HTML email
  output="<pre>$output_raw</pre>"

  # 4. Check if the saved exit status indicates a failure
  if [ $exit_status -ne 0 ]
  then
    mail_subject="[fabian-feichter.at] Executing command - ERROR"
    mail_heading="<h4 style='color: $TEXT_DANGER;'>Error executing <code style='background-color: $BACKGROUND_LIGHT;'>$@</code>:</h4>"

    mail_content="$mail_heading$output"

    echo "$mail_content" | mail -a "$MAIL_HEADER" -s "$mail_subject" "$MAIL_TO"
  fi

  # 5. Return the exit status of the command that was run
  return $exit_status
}