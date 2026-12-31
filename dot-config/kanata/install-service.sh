#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin

if [[ $EUID != 0 || $# != 1 || $1 != /* || ! -x $1 ]]; then
  echo 'Usage: sudo /bin/bash install-service.sh /absolute/path/to/kanata' >&2
  exit 1
fi

source_dir=$(cd "$(dirname "$0")" && pwd)
service_dir="/Library/Application Support/Kanata"
launch_dir=/Library/LaunchDaemons
kanata_label=dev.kanata.kanata
driver_label=org.pqrs.Karabiner-VirtualHIDDevice-Daemon
elements_driver=org.pqrs.service.daemon.Karabiner-VirtualHIDDevice-Daemon
driver_bin="/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon"

[[ -x "$driver_bin" ]]
"$1" --check --cfg "$source_dir/personal.kbd"
plutil -lint "$source_dir/$kanata_label.plist" "$source_dir/$driver_label.plist"

if launchctl print "system/$kanata_label" >/dev/null 2>&1; then
  launchctl bootout "system/$kanata_label"
fi
if pgrep -x kanata >/dev/null; then
  echo "Exit the existing Kanata process before installing the service." >&2
  exit 1
fi

install -d -o root -g wheel -m 755 "$service_dir"
if ! cmp -s "$1" "$service_dir/kanata"; then
  install -o root -g wheel -m 755 "$1" "$service_dir/kanata"
fi
install -o root -g wheel -m 644 "$source_dir/personal.kbd" "$source_dir/start-kanata.sh" "$service_dir/"
install -o root -g wheel -m 644 "$source_dir/$kanata_label.plist" "$service_dir/"

if ! launchctl print "system/$elements_driver" >/dev/null 2>&1 &&
   ! launchctl print "system/$driver_label" >/dev/null 2>&1; then
  install -o root -g wheel -m 644 "$source_dir/$driver_label.plist" "$launch_dir/"
  launchctl enable "system/$driver_label"
  launchctl bootstrap system "$launch_dir/$driver_label.plist"
fi

log="$service_dir/kanata.log"
touch "$log"
log_start=$(( $(stat -f %z "$log") + 1 ))
launchctl enable "system/$kanata_label"
trap '
  launchctl disable "system/$kanata_label" || true
  launchctl bootout "system/$kanata_label" >/dev/null 2>&1 || true
' EXIT
launchctl bootstrap system "$service_dir/$kanata_label.plist"

# A running PID alone does not show that Kanata can send keystrokes.
for ((attempt = 0; attempt < 40; attempt++)); do
  new_log=$(tail -c "+$log_start" "$log")
  job=$(launchctl print "system/$kanata_label")
  if [[ $new_log == *'cleared stale virtual HID keyboard state'* &&
        $new_log == *'keyboard grabbed, entering event processing loop'* &&
        $job == *'state = running'* ]]; then
    install -o root -g wheel -m 644 "$source_dir/$kanata_label.plist" "$launch_dir/"
    trap - EXIT
    printf '%s\n' "Kanata is running and configured to start at boot. Logs: $log"
    exit 0
  fi
  if [[ $job =~ last\ exit\ code\ =\ [0-9] || $job == *'last terminating signal ='* ]]; then
    break
  fi
  sleep 1
done

tail -c "+$log_start" "$log" >&2
echo "Kanata could not verify keyboard input and output. Check macOS permissions for $service_dir/kanata." >&2
exit 1
