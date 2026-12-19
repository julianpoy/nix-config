{
  config,
  lib,
  pkgs,
  ...
}: {
  imports = [
    ../../../mixins/applications/prismlauncher.nix
    ../../../mixins/applications/darktable.nix
    ../../../mixins/applications/discord.nix
    ../../../mixins/applications/element.nix
    ../../../mixins/applications/firefox.nix
    ../../../mixins/applications/gimp.nix
    ../../../mixins/applications/gparted.nix
    ../../../mixins/applications/kenku-fm.nix
    ../../../mixins/applications/libreoffice.nix
    ../../../mixins/applications/mozilla-vpn.nix
    ../../../mixins/applications/nextcloud-desktop.nix
    ../../../mixins/applications/obs.nix
    ../../../mixins/applications/plex-desktop-flatpak.nix
    ../../../mixins/applications/slack.nix
    ../../../mixins/applications/spotify.nix
    ../../../mixins/applications/steam.nix
    ../../../mixins/applications/vlc.nix
    ../../../mixins/cli/coder.nix
    ../../../mixins/cli/docker.nix
    ../../../mixins/cli/fish.nix
    ../../../mixins/cli/neovim.nix
    ../../../mixins/system/appimage.nix
    ../../../mixins/system/flatpak.nix
    ../../../mixins/system/latest-kernel.nix
    ../../../mixins/system/xone.nix
    ../../../mixins/system/yubikey.nix
  ];

  users.users.root.openssh.authorizedKeys.keys = [
  ];
}
