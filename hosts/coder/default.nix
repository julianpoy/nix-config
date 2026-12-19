{mkHost, ...}:
mkHost {
  release = "2605";
  modules = [
    ./configuration.nix
    ./hardware-configuration.nix
    ./qcow.nix

    (import ../../users/coder {stateVersion = "25.05";})

    ../../mixins/shared/base/default.headless.nix

    ../../mixins/cli/coder.nix
    ../../mixins/cli/docker.nix
    ../../mixins/cli/fish.nix
    ../../mixins/cli/neovim.nix
    ../../mixins/system/garbage-collection.nix
    ../../mixins/system/max-user-watches-524288.nix
  ];
}
