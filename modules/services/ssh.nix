{ config, pkgs, ... }:
{
  security.rtkit.enable = true;

  environment.systemPackages = [ pkgs.tailscale pkgs.lan-mouse ];
  services.tailscale = {
    enable = true;
    useRoutingFeatures = "server";
  };
  networking = {
    nftables.enable = true;
    firewall = {
      enable = true;
      trustedInterfaces = [ config.services.tailscale.interfaceName "tailscale0" ];
      allowedUDPPorts = [ config.services.tailscale.port ];
      allowedTCPPorts = [ 22 ];
    };
  };
  systemd = {
    services.tailscaled.serviceConfig.Environment = [ "TS_DEBUG_FIREWALL_MODE=nftables" ];
    network.wait-online.enable = false;
  };
  boot.initrd.systemd.network.wait-online.enable = false;
}
