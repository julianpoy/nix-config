{
  system,
  specialArgs,
  ...
}: {
  default = let
    pkgs = import specialArgs.nixpkgs-2611 {
      system = "${system}";
    };

    preCommit = pkgs.writeShellScript "nix-config-pre-commit" ''
      set -euo pipefail

      formatted=$(mktemp -d)
      trap 'rm -rf "$formatted"' EXIT

      git diff --cached --name-only --diff-filter=ACMR -z -- '*.nix' \
        | git checkout-index -z --stdin --prefix="$formatted/"

      if [ -z "$(ls -A "$formatted")" ]; then
        exit 0
      fi

      ${pkgs.lib.getExe pkgs.alejandra} --quiet "$formatted"

      git diff --cached --name-only --diff-filter=ACMR -z -- '*.nix' \
        | while IFS= read -r -d "" file; do
          if [ -L "$formatted/$file" ] || git show ":$file" | cmp -s - "$formatted/$file"; then
            continue
          fi

          if git diff --quiet -- "$file"; then
            cat "$formatted/$file" > "$file"
          fi

          mode=$(git ls-files --stage -- "$file" | cut -d' ' -f1)
          blob=$(git hash-object -w "$formatted/$file")
          git update-index --cacheinfo "$mode" "$blob" "$file"
          echo "Formatted $file"
        done
    '';
  in
    pkgs.mkShell {
      nativeBuildInputs = with pkgs; [
        nix
        vim
        home-manager
        git
        gnumake
        alejandra
        sops
        ssh-to-age
        gnupg
      ];

      shellHook = ''
        if [ -f devShell.nix ] && hooks="$(git rev-parse --git-common-dir 2>/dev/null)/hooks"; then
          if [ ! -e "$hooks/pre-commit" ] || [[ "$(readlink "$hooks/pre-commit")" == /nix/store/*-nix-config-pre-commit ]]; then
            mkdir -p "$hooks"
            ln -sfn ${preCommit} "$hooks/pre-commit"
          fi
        fi
      '';
    };
}
