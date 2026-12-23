# fcp-support SlackBuild

SlackBuild for [fcp-support](https://github.com/geoffreybennett/fcp-support)
1.0beta1 by Geoffrey Bennett, without systemd. It provides fcp-server,
the user-space driver that the Linux FCP kernel driver (kernel 6.14+)
needs for the Focusrite Scarlett 4th Gen 16i16, 18i16 and 18i20 and the
ISA C8X, and fcp-tool for firmware updates.

Built and tested on Slackware -current with a Scarlett 4th Gen 18i20.
It follows SlackBuilds.org conventions.

## Changes from upstream

Upstream depends on systemd. This SlackBuild replaces those parts:

- A udev rule (`99-fcp.rules`) runs `/usr/libexec/fcp-server-start`
  when the interface appears, in place of the `fcp-server@.service`
  unit. The launcher also creates `/run/fcp-server` (root:audio, 2770),
  in place of the tmpfiles.d entry, and starts one server per card.
- `fcp-support-syslog.patch` makes fcp-server log to syslog
  (`/var/log/messages`) instead of the systemd journal.

## Building

Download the source tarball listed in `fcp-support.info` into this
directory, then as root:

    ./fcp-support.SlackBuild
    installpkg /tmp/fcp-support-1.0beta1-*_SBo.tgz

Then power-cycle the interface, or run:

    udevadm trigger --subsystem-match=sound --action=add

Check that it started with `pgrep -a fcp-server`.

## Disabling ALSA state restore

Upstream asks that ALSA's own save and restore be disabled for these
interfaces, or it can overwrite their settings. On Slackware, as root:

    chmod -x /etc/rc.d/rc.alsa
    rm -f /var/lib/alsa/asound.state
    touch /etc/udev/rules.d/90-alsa-restore.rules
    udevadm control --reload

The last two lines mask the udev rule that restores state when a card
appears. This affects all sound cards, so the package doesn't do it.

## Related

- [alsa-scarlett-gui SlackBuild](https://github.com/syntheticErik/alsa-scarlett-gui-SlackBuild),
  the control panel
- Firmware: Geoffrey Bennett's scarlett4-firmware repo (not packaged
  here)

## License

The SlackBuild and its support files are released under the
SlackBuilds.org template license. See `LICENSE`.
fcp-support itself is GPL-3.0-or-later.
