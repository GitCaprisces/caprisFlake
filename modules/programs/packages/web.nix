{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    qbittorrent
	  beeper
	  vesktop
  ];
}
