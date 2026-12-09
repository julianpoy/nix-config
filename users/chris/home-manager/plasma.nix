{
  lib,
  osConfig,
  plasma-manager,
  ...
}: {
  imports = [
    plasma-manager.homeModules.plasma-manager
  ];

  config = lib.mkIf ((osConfig.services.desktopManager.plasma6.enable or false) && osConfig.boot.resumeDevice != "") {
    programs.plasma = {
      enable = true;

      powerdevil = {
        AC.whenSleepingEnter = "standbyThenHibernate";
        battery.whenSleepingEnter = "standbyThenHibernate";
        lowBattery.whenSleepingEnter = "standbyThenHibernate";
      };
    };
  };
}
