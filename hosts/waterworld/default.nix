{mkHost, ...}:
mkHost {
  release = "2605";
  modules = [
    ./disk-config.nix

    ./configuration.nix
    ./hardware-configuration.nix

    (import ../../users/boushi {stateVersion = "25.05";})

    ../../mixins/shared/base
    ../../mixins/shared/boush

    ../../mixins/system/bluetooth.nix
    ../../mixins/system/garbage-collection.nix
  ];
}
