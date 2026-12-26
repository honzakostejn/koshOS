{ ... }:
{
  # noctalia's tray only lists StatusNotifier items, so udiskie has to start
  # with --appindicator instead of the legacy GtkStatusIcon
  xsession.preferStatusNotifierItems = true;

  # udisks2 runs at the system level; udiskie is the per-user daemon that
  # mounts removable media under /run/media and offers the tray menu.
  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
  };
}
