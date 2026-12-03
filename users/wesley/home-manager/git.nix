{
  pkgs,
  config,
  ...
}: {
  # These are additions to the shared git-sensible mixin
  programs.git.settings = {
    user.name = "Wesley Huang";
    user.email = "huangw1493@gmail.com";
  };
}
