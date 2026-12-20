{
  pkgs,
  config,
  lib,
  ...
}: {
  home-manager.users.chris = {
    imports = [
      ../../home-manager-mixins/base.nix
      ../../home-manager-mixins/btop-julianpoy.nix
      ../../home-manager-mixins/claude-julianpoy.nix
      ../../home-manager-mixins/direnv.nix
      ../../home-manager-mixins/ghostty-julianpoy.nix
      ../../home-manager-mixins/neovim-julianpoy.nix
      ../../home-manager-mixins/plasma-julianpoy.nix
      ../../home-manager-mixins/tmux-julianpoy.nix

      ./git.nix
      ./plasma.nix
      ./shell.nix
      ./yubikey-ssh.nix
    ];
  };
}
