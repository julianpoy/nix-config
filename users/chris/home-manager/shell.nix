{
  specialArgs,
  pkgs,
  lib,
  config,
  ...
}: {
  imports = [
    ../../home-manager-mixins/fish-julianpoy.nix
  ];

  home.shellAliases = {
    vim = "nvim";
    vi = "nvim";
    htop = "btop";
    tmux = "${specialArgs.dotfiles}/tmux-5522";
  };

  programs.fish.plugins = [
    {
      name = "bobthefish";
      src = pkgs.fishPlugins.bobthefish.src;
    }
  ];

  programs.fish.functions = {
  };
}
