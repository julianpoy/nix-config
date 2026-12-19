{mkHost, ...}:
mkHost {
  release = "2611";
  modules = [
    ./disk-config.nix

    ./configuration.nix
    ./hardware-configuration.nix

    (import ../../users/coop {stateVersion = "25.05";})
    (import ../../users/coop-admin {stateVersion = "25.05";})
    (import ../../users/coop-cmeyer {stateVersion = "25.05";})

    ../../mixins/shared/base
    ../../mixins/shared/coop

    ../../mixins/system/nvidia.nix
  ];
}
