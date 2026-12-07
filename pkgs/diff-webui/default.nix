{pkgs}: let
  pname = "diff-webui";
  version = "0.2.0";
  libraryPath = pkgs.lib.makeLibraryPath [pkgs.glibc pkgs.stdenv.cc.cc.lib];
in
  pkgs.stdenvNoCC.mkDerivation {
    inherit pname version;

    src = pkgs.fetchurl {
      url = "https://github.com/julianpoy/diff-webui/releases/download/v${version}/diff-webui-linux-x64.tar.gz";
      hash = "sha256-1BR9As7Fid/0TFSC+XUx06zAh6dGJcucMN/jCOfaqDE=";
    };

    sourceRoot = ".";
    dontFixup = true;

    installPhase = ''
      install -Dm755 diff-webui $out/libexec/diff-webui
      mkdir -p $out/bin
      cat > $out/bin/diff-webui <<EOF
      #!${pkgs.runtimeShell}
      export PATH=${pkgs.git}/bin:\$PATH
      exec ${pkgs.stdenv.cc.bintools.dynamicLinker} --library-path ${libraryPath} $out/libexec/diff-webui "\$@"
      EOF
      chmod +x $out/bin/diff-webui
    '';
  }
