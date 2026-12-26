# Dovecot SSL Symlink

The symlinks in this directory exist to satisfy Dovecot’s default SSL path.

## Why

Dovecot’s default config (`conf.d/10-ssl.conf`) expects:

    /etc/dovecot/private/dovecot.pem

But certificates are managed by Let’s Encrypt and stored under:

    /etc/letsencrypt/live/...

Dovecot validates SSL paths *before* applying local overrides, so it fails
if the default file does not exist — even if a correct path is set later
in `local.conf`.

## Fix

A symlink points the default path to the Let’s Encrypt cert:

    /etc/dovecot/private/dovecot.pem -> /etc/letsencrypt/live/<domain>/fullchain.pem

(and similarly for the key)

## Created because

Dovecot failed with:

    ssl_server_cert_file: open(/etc/dovecot/private/dovecot.pem) failed: No such file