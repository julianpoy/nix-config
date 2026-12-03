{
  pkgs,
  config,
  ...
}: {
  # These are additions to the shared git-sensible mixin
  programs.git.settings = {
    user.name = "Boushi";
    user.email = "chris.gomez.1993@gmail.com";
  };
}
