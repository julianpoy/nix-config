{
  config,
  pkgs,
  ...
}: let
  atticConfig = pkgs.writeTextDir "attic/config.toml" ''
    default-server = "tartarus"

    [servers.tartarus]
    endpoint = "https://attic.tartarus.cloud/"
    token-file = "${config.sops.secrets.attic-push-token.path}"
  '';

  precache = pkgs.writeShellApplication {
    name = "hosts-attic-precache";
    runtimeInputs = [pkgs.nix pkgs.git pkgs.jq pkgs.attic-client];
    text = ''
      repo="julianpoy/nix-config"
      last_rev_file="$STATE_DIRECTORY/last-rev"
      failed_attempts_file="$STATE_DIRECTORY/failed-attempts"
      max_failed_attempts=4

      rev=$(git ls-remote --exit-code "https://github.com/$repo" refs/heads/main | cut -f1)

      if [ "$rev" = "$(cat "$last_rev_file" 2>/dev/null || true)" ]; then
        exit 0
      fi

      failed_attempts=0
      if [ -f "$failed_attempts_file" ] && [ "$(cut -d' ' -f1 "$failed_attempts_file")" = "$rev" ]; then
        failed_attempts=$(cut -d' ' -f2 "$failed_attempts_file")
      fi

      if [ "$failed_attempts" -ge "$max_failed_attempts" ]; then
        echo "Skipping $rev after $failed_attempts failed attempts"
        exit 0
      fi

      flake="github:$repo/$rev"

      mapfile -t hosts < <(nix eval --json "$flake#nixosConfigurations" --apply builtins.attrNames | jq -r '.[]')

      systems=()
      failed_hosts=()
      for host in "''${hosts[@]}"; do
        if system=$(nix build --no-link --print-out-paths --keep-going "$flake#nixosConfigurations.$host.config.system.build.toplevel"); then
          systems+=("$system")
        else
          failed_hosts+=("$host")
        fi
      done

      push_succeeded=true
      if [ "''${#systems[@]}" -gt 0 ] && ! attic push tartarus "''${systems[@]}"; then
        push_succeeded=false
      fi

      if [ "''${#failed_hosts[@]}" -eq 0 ] && [ "$push_succeeded" = true ]; then
        echo "$rev" > "$last_rev_file"
        rm -f "$failed_attempts_file"
        exit 0
      fi

      echo "$rev $((failed_attempts + 1))" > "$failed_attempts_file"

      if [ "''${#failed_hosts[@]}" -gt 0 ]; then
        echo "Failed to build: ''${failed_hosts[*]}" >&2
      fi
      if [ "$push_succeeded" = false ]; then
        echo "Failed to push to attic" >&2
      fi
      exit 1
    '';
  };
in {
  sops.secrets.attic-push-token.sopsFile = ../../secrets/attic/push-token.yaml;

  systemd.services.hosts-attic-precache = {
    description = "Build every host in nix-config and push the results to attic";
    wants = ["network-online.target"];
    after = ["network-online.target"];
    restartIfChanged = false;
    environment = {
      XDG_CONFIG_HOME = "${atticConfig}";
      NIX_REMOTE = "daemon";
    };
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${precache}/bin/hosts-attic-precache";
      StateDirectory = "hosts-attic-precache";
      TimeoutStartSec = "4h";
      CPUSchedulingPolicy = "idle";
      IOSchedulingClass = "idle";
    };
  };

  systemd.timers.hosts-attic-precache = {
    wantedBy = ["timers.target"];
    timerConfig = {
      OnBootSec = "5min";
      OnUnitInactiveSec = "5min";
    };
  };
}
