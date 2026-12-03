{
  config,
  lib,
  pkgs,
  options,
  ...
}: {
  services.openssh.enable = true;
  services.avahi =
    {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    }
    // (
      if options.services.avahi ? settings
      then {
        settings.publish = {
          disable-publishing = false;
          disable-user-service-publishing = false;
          publish-addresses = true;
          publish-domain = true;
          publish-hinfo = true;
          publish-workstation = true;
        };
      }
      else {
        publish = {
          enable = true;
          addresses = true;
          domain = true;
          hinfo = true;
          userServices = true;
          workstation = true;
        };
      }
    );
}
