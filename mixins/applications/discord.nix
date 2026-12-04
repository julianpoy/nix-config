{
  config,
  pkgsUnstable,
  ...
}: let
  discord = pkgsUnstable.discord.override {
    unwrappedDiscord = pkgsUnstable.discord.unwrappedDiscord.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [pkgsUnstable.jq];
      postInstall =
        (old.postInstall or "")
        + ''
          for app in $out/opt/*/; do
            jq --arg root "''${app}modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
              "$app/resources/build_info.json" > build_info.json
            install -m444 build_info.json "$app/resources/build_info.json"
          done
        '';
    });
  };
in {
  # WARNING: The default nixpkgs Discord version does not support Krisp
  # Use the discord-flatpak.nix config if you value ML noise supression

  environment.systemPackages = [
    discord
  ];
}
