{ ... }:
{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # system.activationScripts = {
  #   diffGens = ''
  #     PATH=${pkgs.nix}/bin:$PATH
  #     if [ -e /run/booted-system ]; then
  #       ${pkgs.nvd}/bin/nvd diff /run/booted-system /run/current-system | ${pkgs.lolcat}/bin/lolcat
  #     else
  #       echo "No booted system found, skipping diff" | ${pkgs.lolcat}/bin/lolcat
  #     fi
  #   '';
  # };
}
