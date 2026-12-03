{
  config,
  pkgs,
  lib,
  options,
  ...
}: {
  config = lib.mkMerge [
    {
      environment.systemPackages = with pkgs; [solaar];

      hardware.logitech.wireless.enable = true;
    }
    (
      if options.programs ? solaar
      then {programs.solaar.enable = true;}
      else {hardware.logitech.wireless.enableGraphical = true;}
    )
  ];
}
