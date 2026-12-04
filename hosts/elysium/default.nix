{specialArgs, ...}:
specialArgs.nixpkgs-2605.lib.nixosSystem {
  inherit specialArgs;
  system = "x86_64-linux";
  modules = [
    specialArgs.disko.nixosModules.disko
    ./disk-config.nix

    ./configuration.nix
    ./hardware-configuration.nix

    (import "${specialArgs.home-manager-2605}/nixos")
    ({...}: {home-manager.extraSpecialArgs = specialArgs;})
    (import ../../users/tartarus {stateVersion = "25.05";})
    (import ../../users/tartarus-coderhost {stateVersion = "25.05";})

    ../../mixins/shared/base/default.headless.nix

    ../../mixins/cli/fish.nix
    ../../mixins/cli/neovim.nix
    ../../mixins/system/amd-pstate-balance-power.nix
    ../../mixins/system/attic-push.nix
    ../../mixins/system/coder-attic-precache.nix
    ../../mixins/system/coder-base-image.nix
    ../../mixins/system/garbage-collection.nix
    ../../mixins/system/hosts-attic-precache.nix
    ../../mixins/system/k3s-nvidia.nix
    ({pkgs, ...}: {boot.kernelPackages = pkgs.linuxPackages_6_18;})
    ../../mixins/system/libvirt-kvm.nix
    ../../mixins/system/nvidia-for-server.nix
    ../../mixins/system/swap64.nix
  ];
}
