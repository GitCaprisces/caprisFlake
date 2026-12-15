{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    dust
    nvd
    android-tools
    ani-cli
    bat
    ghostty
    wezterm
    helix
    nixd
    fastfetch
    btop
    manga-tui
    devenv
  ];
}
