#!/bin/sh
set -eu

service nginx start
exec /usr/sbin/sshd -D
