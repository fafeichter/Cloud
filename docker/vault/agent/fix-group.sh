#!/bin/sh

# Gives a rendered file to the group of its directory (e.g. "postfix"),
# so that the host service is able to read it.

chgrp "$(stat -c %g "$(dirname "$1")")" "$1"