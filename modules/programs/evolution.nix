{ pkgs, ... }:
{
  programs.evolution = {
    plugins = [ pkgs.evolution-ews ];
  };
}
