#!/bin/bash

# ======================================================
# Updates and upgrades all packages of the distribution.
# ======================================================

echo "\n--> apt-get: update"
apt-get update

echo "\n--> apt-get: upgrade"
yes | apt-get upgrade

#echo "\n--> apt-get: dist-upgrade"
#apt-get dist-upgrade

echo "\n--> apt-get: clean"
yes | apt-get clean

echo "\n--> apt-get: autoclean"
yes | apt-get autoclean

echo "\n--> apt-get: autoremove "
yes | apt-get autoremove

echo ""