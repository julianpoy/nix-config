{pkgs}: let
  runtimeLibs = with pkgs; [
    nss
    nspr
    glib
    gtk3
    pango
    cairo
    cups
    dbus
    expat
    at-spi2-atk
    libuuid
    libsecret
    libnotify
    libdrm
    libxkbcommon
    alsa-lib
    libGL
    libgbm
    systemd

    libx11
    libxcb
    libxcomposite
    libxcursor
    libxdamage
    libxext
    libxfixes
    libxi
    libxrandr
    libxtst
  ];
in
  pkgs.stdenv.mkDerivation rec {
    pname = "feynote";
    version = "1.0.0-beta40";

    src = pkgs.fetchurl {
      url = "https://feynote-public.s3.us-east-1.amazonaws.com/desktop/v${version}/FeyNote-linux-amd64.deb";
      hash = "sha256-QHQ5kU5E0/KpwbOV5AdnzmUbv6fncTf0RAlucsXSeks=";
    };

    nativeBuildInputs = with pkgs; [
      dpkg
      autoPatchelfHook
      makeWrapper
    ];

    buildInputs = runtimeLibs;

    unpackPhase = ''
      runHook preUnpack
      dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p $out/libexec/feynote
      cp -r usr/lib/feynote-desktop/* $out/libexec/feynote/

      mkdir -p $out/bin
      ln -s $out/libexec/feynote/feynote-desktop $out/bin/feynote

      mkdir -p $out/share/applications
      cat > $out/share/applications/feynote.desktop <<EOF
      [Desktop Entry]
      Name=FeyNote
      Comment=A fantasy themed note taking app oriented towards TTRPGs
      Exec=feynote %U
      Icon=feynote
      Terminal=false
      Type=Application
      StartupNotify=true
      StartupWMClass=FeyNote
      Categories=Utility;
      EOF

      for size in 16 32 128 256 512; do
        mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
        cp usr/lib/feynote-desktop/resources/icons/feynote.iconset/icon_''${size}x''${size}.png \
          $out/share/icons/hicolor/''${size}x''${size}/apps/feynote.png
      done

      runHook postInstall
    '';

    postFixup = ''
      wrapProgram $out/libexec/feynote/feynote-desktop \
        --prefix LD_LIBRARY_PATH : ${pkgs.lib.makeLibraryPath runtimeLibs}
    '';

    meta = with pkgs.lib; {
      description = "Fantasy themed note taking app oriented towards tabletop roleplaying games";
      homepage = "https://feynote.com";
      license = licenses.unfree;
      platforms = ["x86_64-linux"];
      maintainers = [];
    };
  }
