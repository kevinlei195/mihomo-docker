#!/bin/sh

export SECRET="${MIHOMO_SECRET}"

exec /usr/local/bin/mihomo -f /root/.config/mihomo/config.yaml
