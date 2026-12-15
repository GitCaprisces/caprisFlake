{ config, ... }:
{
  imports =
    [
      ./../../cachix.nix
      ./hardware-configuration.nix
      ./../../modules
    ];
 system.stateVersion = "24.05";
}
