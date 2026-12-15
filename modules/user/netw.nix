{ ... }:
{
  networking.hostName = "capriLap"; # Define your hostname.

  # networking
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  # Open ports in the firewall.
  networking.firewall = {
    interfaces.virbr0.allowedUDPPorts = [ 53 67 ];
    checkReversePath = "loose";
    trustedInterfaces = ["tailscale0"];
    allowedTCPPorts = [
      8554 # RTSP streaming (screen content)
      7250 # WFD control
      5353 # mDNS/Bonjour (sometimes TCP)
      80 # WebGUI for issabel
      443 # WebGUI for issabel
      1433
      65535
    ];
    allowedUDPPorts = [
      5353 # mDNS/Bonjour (essential for device discovery)
      7236 # Wi-Fi Display/Miracast
      1433
      5060 # SIP for issabel
      1900 # SSDP (UPnP discovery)
      3702 # WS-Discovery
    ];
    allowedUDPPortRanges = [
      { from = 7236; to = 7240; } # WiFi Display range
      { from = 10000; to= 20000; } # RTP audio for issabel
      { from = 8088; to = 8089; } # Asterisk for WebRTC on issabel
    ];
  };
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;
  # Configure network proxy
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  networking.networkmanager.enable = true;
}
