{ pkgs, ... }:
{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      function fish_greeting
        ${pkgs.fortune}/bin/fortune | ${pkgs.cowsay}/bin/cowsay
      end
    '';
  };
  #remember to add aliases here please
  environment.systemPackages = with pkgs; [
    oh-my-fish
    # nushell
  ];
  environment.variables =
    {
      EDITOR = "hx";
      VISUAL = "hx";
      SUDOEDITOR = "hx";
    };
}
