{ pkgs, ... }:
{
  hardware.openrazer = {
    enable = true;
  };
  environment.systemPackages = with pkgs; [
    polychromatic
  ];
  users.users.capris.extraGroups = [ "openrazer" ];
}
