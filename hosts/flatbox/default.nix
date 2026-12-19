{
  mkHost,
  specialArgs,
  ...
}:
mkHost {
  release = "2605";
  modules = [
    ./disk-config.nix

    ./configuration.nix
    ./hardware-configuration.nix

    (import ../../users/juno {stateVersion = "25.05";})

    "${specialArgs.nixos-hardware}/framework/13-inch/7040-amd"

    ../../mixins/shared/base

    ../../mixins/applications/discord.nix
    ../../mixins/applications/firefox.nix
    ../../mixins/applications/jetbrains/datagrip.nix
    ../../mixins/applications/jetbrains/gateway.nix
    ../../mixins/applications/jetbrains/idea-ultimate.nix
    ../../mixins/applications/opera-flatpak.nix
    ../../mixins/applications/vlc.nix
    ../../mixins/cli/coder.nix
    ../../mixins/cli/neovim.nix
    ../../mixins/system/audio/framework-13-7040-amd.nix
    ../../mixins/system/amdtuning.nix
    ../../mixins/system/appimage.nix
    ../../mixins/system/bluetooth.nix
    ../../mixins/system/fingerprint.nix
    ../../mixins/system/fwupd.nix
    ../../mixins/system/garbage-collection.nix
    ../../mixins/system/latest-kernel.nix
  ];
}
