{ pkgs, ... }:
{
   environment.systemPackages = [ pkgs.herdr pkgs.opencode ]; 
}
