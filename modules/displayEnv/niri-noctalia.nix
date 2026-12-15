{ inputs, pkgs, ... }:
{
  imports = [ inputs.luciole.nixosModules.default ];
  programs.luciole.enable = true;

  environment.systemPackages = with pkgs; [
    # Niri + Noctalia run
    niri
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    wlr-randr
    wayland
    xwayland-satellite
    networkmanager
    bluez
    bluez-tools
    # Graphics and audio
    ddcutil
    mesa
    pipewire
    wireplumber
    xdg-desktop-portal
    xdg-desktop-portal-wlr
    #Clipboard and screenshots
    wl-clipboard-rs
    ueberzugpp
    grim
    slurp
    # useful programs from gnome
    luciole
    gnome-feeds
    mission-center
    gnome-remote-desktop
  ];
  programs = {
    niri = {
      enable = true;
    };
    noctalia = {
      enable = true;
      recommendedServices.enable = true;
      systemd.enable = true;
    };
  };
  networking.networkmanager.enable = true;
  services = {
    gvfs.enable = true;
    displayManager.noctalia-greeter.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      jack.enable = true;
      pulse.enable = true;
    };
    power-profiles-daemon.enable = true;
    upower.enable = true;
    blueman.enable = true;
    dbus.packages = [ pkgs.xdg-desktop-portal-wlr ];
    cockpit.enable = true;
  };
  hardware = {
    # bluethooth.enable = true;
    graphics.extraPackages = with pkgs; [
      intel-media-driver
      intel-vaapi-driver
    ];
  };
  boot.kernelModules = [ "kvm-intel" ];
  programs.kdeconnect.enable = true;
}
