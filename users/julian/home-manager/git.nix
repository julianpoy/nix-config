{
  pkgs,
  config,
  ...
}: {
  # These are additions to the shared git-sensible mixin
  programs.git = {
    settings = {
      user.name = "Julian Poyourow";
      user.email = "julian@poyourow.com";
      commit.gpgsign = true;
      tag.gpgSign = true;
      user.signingkey = "0x72DC5D65A37D62C2";
      gpg.format = "openpgp";
    };
  };
}
