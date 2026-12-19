{mkHost, ...}:
mkHost {
  release = "2605";
  modules = [
    ./disk-config.nix

    ./configuration.nix
    ./hardware-configuration.nix

    (import ../../users/tartarus {stateVersion = "25.05";})

    ../../mixins/shared/base/default.headless.nix

    ../../mixins/cli/fish.nix
    ../../mixins/cli/neovim.nix
    ../../mixins/system/garbage-collection.nix
    ../../mixins/system/latest-kernel.nix
    # ../../mixins/system/libvirt-kvm.nix
  ];
}
