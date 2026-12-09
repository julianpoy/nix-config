{
  config,
  lib,
  pkgs,
  ...
}: {
  networking.hostName = "orange";

  boot.resumeDevice = "/dev/disk/by-partlabel/disk-main-root";
  boot.kernelParams = ["resume_offset=63023104"];

  systemd.sleep.settings.Sleep.HibernateDelaySec = "2h";

  system.stateVersion = "25.05";
}
