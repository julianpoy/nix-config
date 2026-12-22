{
  pkgs,
  config,
  ...
}: {
  # These are additions to the shared git-sensible mixin
  programs.git = {
    settings = {
      user.name = "Chris Meyer";
      user.email = "chrismeyer175@gmail.com";
      commit.gpgsign = true;
      tag.gpgSign = true;
      user.signingkey = "0x490DEEFCA7F3BE86";
      gpg.format = "openpgp";
      core.editor = "nvim";
    };
  };
}
