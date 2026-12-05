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
  environment.systemPackages = [
    discord
  ];
}
