{ config, pkgs, ... }:
let

  # gruvboxplus = import ./ricing/themes/gruvbox-plus.nix { inherit pkgs; };
in
{
  home.username = "caprisces";
  home.homeDirectory = "/home/caprisces";

  home.stateVersion = "24.05";

  home.packages = with pkgs; [
    mpv
    gh
    chafa
    poppler-utils
    bat
    ueberzug
    ffmpegthumbnailer
    qimgv
    helix
    beeper
    librewolf
    alacritty
    helix
    xivlauncher
  ];
  # Home Manager is pretty good at managing dotfiles. The primary way to manage
  # plain files is through 'home.file'.
  home.sessionVariables = {
    # EDITOR = "emacs";
    EDITOR = "hx";
    VISUAL = "hx";
    SUDO_EDITOR = "hx";
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "image/png" = "qimgv.desktop";
      "image/jpeg" = "qimgv.desktop";
      "image/gif" = "qimgv.desktop";
      "video/mp4" = "qimgv.desktop";
    };
  };
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
