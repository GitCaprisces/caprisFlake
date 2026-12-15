{ pkgs, ... }:
{
  # DE configuration
  ## Gnome
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  environment.gnome.excludePackages = with pkgs; [
    gnome-software
    gnome-text-editor
    gnome-console
    gnome-tour
    gnome-characters
    geary
    gnome-calendar
    gnome-contacts
    gnome-system-monitor
  ];

  environment.systemPackages = with pkgs; [
    gnome-remote-desktop
    gnome-network-displays
    mission-center
    # sticky-notes
    gnome-tweaks
    gnome-feeds
    gnomeExtensions.pop-shell
    # gnomeExtensions.mpris-label
    gnomeExtensions.color-picker
    gnomeExtensions.tailscale
    gnomeExtensions.tweaks-in-system-menu
    gnomeExtensions.appindicator
    # gnomeExtensions.useless-gaps
    # gnomeExtensions.undecorate
    gnomeExtensions.caffeine
    gnomeExtensions.system-monitor
    # gnomeExtensions.search-light
    gnomeExtensions.paperwm
  ];
  # If on Intel (most common)
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
    intel-vaapi-driver
  ];

  # Kernel modules for display
  boot.kernelModules = [ "kvm-intel" ]; # or "kvm-amd" for AMD

  programs.kdeconnect = {
    package = pkgs.gnomeExtensions.gsconnect;
  };
}
