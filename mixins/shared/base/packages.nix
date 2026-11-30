{
  config,
  pkgs,
  pkgsUnstable,
  ...
}: {
  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    tmux
    htop
    btop-rocm
    git
    nettools
    gnumake
    python3
    alejandra
    zip
    unzip
    jq

    usbutils
    pciutils
    hwinfo

    dnsutils
    cifs-utils
    wakeonlan
    pkgsUnstable.ghostty
    qpwgraph
    ncdu
    powerline-fonts
    netcat
    killall
    ethtool
    iperf3
  ];
}
