{
  pkgs,
  config,
  ...
}: {
  # These are additions to the shared git-sensible mixin
  programs.git.settings = {
    user.name = "Jonathan Nuno";
    user.email = "jonathan_nuno@outlook.com";
  };
}
