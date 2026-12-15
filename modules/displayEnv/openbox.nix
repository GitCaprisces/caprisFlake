{ pkgs, ... }:
{
  environment.systemPackages = [
    pkgs.openbox
    pkgs.openbox-menu
  ];
}
