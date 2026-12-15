{ pkgs, ... }:
{
    # Enable CUPS to print documents.
  services.printing.enable = true;

  # services.
  services.flatpak.enable = true;
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    #media-session.enable = true;
  };
  environment.systemPackages = [ pkgs.glib pkgs.sshfs ];

  # Enable MEGA sync
  services.megasync.enable = true;
}
