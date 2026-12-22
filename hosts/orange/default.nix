{
  mkHost,
  specialArgs,
  ...
}:
mkHost {
  release = "2611";
  modules = [
    ./disk-config.nix

    ./configuration.nix
    ./hardware-configuration.nix

    (import ../../users/chris {stateVersion = "25.05";})

    "${specialArgs.nixos-hardware}/framework/13-inch/7040-amd"

    ../shared/base

    ../../mixins/applications/blender.nix
    ../../mixins/applications/dbeaver.nix
    ../../mixins/applications/discord.nix
    ../../mixins/applications/firefox.nix
    ../../mixins/applications/gimp.nix
    ../../mixins/applications/google-chrome.nix
    ../../mixins/applications/libreoffice.nix
    ../../mixins/applications/logitech.nix
    ../../mixins/applications/obs.nix
    ../../mixins/applications/spotify.nix
    ../../mixins/applications/steam.nix
    ../../mixins/applications/unity.nix
    ../../mixins/applications/vlc.nix
    ../../mixins/applications/zoom-us.nix
    ../../mixins/cli/claude-code.nix
    ../../mixins/cli/coder.nix
    ../../mixins/cli/diff-webui.nix
    ../../mixins/cli/docker.nix
    ../../mixins/cli/fish.nix
    ../../mixins/cli/github.nix
    ../../mixins/cli/imagemagick.nix
    ../../mixins/cli/inotify-tools.nix
    ../../mixins/cli/neovim.nix
    ../../mixins/system/audio/block-mic-autoadjust.nix
    ../../mixins/system/audio/framework-13-7040-amd.nix
    ../../mixins/system/amdtuning.nix
    ../../mixins/system/appimage.nix
    ../../mixins/system/auto-upgrade.nix
    ../../mixins/system/bluetooth.nix
    ../../mixins/system/fingerprint.nix
    ../../mixins/system/fwupd.nix
    ../../mixins/system/garbage-collection.nix
    ../../mixins/system/swap32.nix
    ../../mixins/system/latest-kernel.nix
    ../../mixins/system/yubikey.nix
  ];
}
