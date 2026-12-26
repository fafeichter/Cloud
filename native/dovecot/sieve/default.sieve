require ["imap4flags", "fileinto", "mailbox"];

# Add SMTP flag to mails which Spamassassin tagged as spam and continue
if header :contains "X-Spam-Flag" "YES" {
     addflag "Junk";
}

# Delete mails with a Spamassassin score of 10.0 or more
if header :contains "X-Spam-Level" "**********" {
  discard;
  stop;
}

# Move mails marked by Spamassassin as spam into the spam folder
if header :contains "X-Spam-Flag" "YES" {
    fileinto :create "Junk";
    stop;
}