{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    p7zip
    libreoffice
    collabora-desktop
    vikunja-desktop
    dbeaver-bin
    postgresql
    ente-auth
    keepassxc
  ];
}
