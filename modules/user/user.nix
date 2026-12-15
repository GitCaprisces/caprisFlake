{ pkgs, ... }:
{
  environment.shells = [ pkgs.nushell ];
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.defaultUserShell = pkgs.nushell;
  users.users.capris = {
    isNormalUser = true;
    description = "fischziege";
    extraGroups = [ "wireshark" "networkmanager" "wheel" ];
  };
}
