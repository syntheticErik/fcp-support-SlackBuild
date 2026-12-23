# Pick up the new udev rule without a reboot
if [ -x /sbin/udevadm ]; then
  /sbin/udevadm control --reload-rules >/dev/null 2>&1
fi
