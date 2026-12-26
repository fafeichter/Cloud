#!/bin/bash
set -e

CLOUD="/cloud"

echo "==> Creating symlinks..."

mkdir -p /etc/docker

ln -sfT "$CLOUD/native/apache2" /etc/apache2
ln -sfT "$CLOUD/native/cloud" /etc/cloud
ln -sfT "$CLOUD/native/cron/health" /etc/cron.d/health
ln -sfT "$CLOUD/native/cron/reminder" /etc/cron.d/reminder
ln -sfT "$CLOUD/native/cron/spam" /etc/cron.d/spam
ln -sfT "$CLOUD/native/cron/ssl" /etc/cron.d/ssl
ln -sfT "$CLOUD/native/docker/daemon.json" /etc/docker/daemon.json
ln -sfT "$CLOUD/native/dovecot" /etc/dovecot
ln -sfT "$CLOUD/native/fail2ban" /etc/fail2ban
ln -sfT "$CLOUD/native/opendkim/opendkim.conf" /etc/opendkim.conf
ln -sfT "$CLOUD/native/postfix" /etc/postfix
ln -sfT "$CLOUD/native/spamassassin" /etc/spamassassin

ln -sfT "$CLOUD/bash/.bashrc" /root/.bashrc
ln -sfT "$CLOUD/native/ssh/authorized_keys" /root/.ssh/authorized_keys
ln -sfT "$CLOUD/scripts" /root/scripts
ln -sfT "$CLOUD/scripts/deploy-all.sh" /root/deploy-all.sh
ln -sfT "$CLOUD/scripts/update.sh" /root/update.sh

echo "==> Symlinks creation complete!"