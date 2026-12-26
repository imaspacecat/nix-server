{ config, ... }:

{
  networking.networkmanager.enable = true;
  services.tailscale.enable = true;
  networking.firewall = {
    enable = true;
    interfaces.${config.services.tailscale.interfaceName}.allowedTCPPorts = [ 22 ];
  };
}
