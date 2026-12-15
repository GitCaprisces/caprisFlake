{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    nushell
  ];

  environment.variables = {
    EDITOR = "hx";
    VISUAL = "hx";
    SUDOEDITOR = "hx";
  };
}
