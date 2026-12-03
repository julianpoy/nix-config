{
  pkgs,
  config,
  ...
}: {
  # These are additions to the shared git-sensible mixin
  programs.git.settings = {
    user.name = "Michael Botsko";
    user.email = "mbotsko7@gmail.com";
  };
}
