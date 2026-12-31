#!/bin/bash
set -euo pipefail

service_dir="/Library/Application Support/Kanata"
socket_dir="/Library/Application Support/org.pqrs/tmp/rootonly/vhidd_server"

# launchd starts the two jobs independently. Give the DriverKit daemon time
# to create its socket before asking Kanata to open the physical keyboard.
for ((attempt = 0; attempt < 30; attempt++)); do
  for socket in "$socket_dir/"*.sock; do
    if [[ -S "$socket" ]]; then
      exec "$service_dir/kanata" --cfg "$service_dir/personal.kbd"
    fi
  done
  /bin/sleep 1
done

echo "Karabiner's virtual keyboard daemon did not expose a socket." >&2
exit 1
