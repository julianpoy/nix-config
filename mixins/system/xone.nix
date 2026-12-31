{
  config,
  pkgs,
  ...
}: {
  nixpkgs.overlays = [
    (final: prev: {
      kernelPackagesExtensions =
        prev.kernelPackagesExtensions
        ++ [
          (_: kernelPrev: {
            xone = kernelPrev.xone.overrideAttrs (finalAttrs: _: {
              version = "0.6.2";
              src = final.fetchFromGitHub {
                owner = "dlundqvist";
                repo = "xone";
                tag = "v${finalAttrs.version}";
                hash = "sha256-rBGXDXx3PkuN+qSsl/oWJrqsdaUtoxowxe4OB6w3hFw=";
              };
            });
          })
        ];
    })
  ];

  environment.systemPackages = with pkgs; [linuxKernel.packages.linux_zen.xone];
  hardware.xone.enable = true;
}
