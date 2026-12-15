{ ... }:
{
  stylix = {
    enable = true;
    targets = {
      qt.enable = false; # Disable Qt theming to avoid qgnomeplatform issues
      # nushell.colors.enable = true;
    };
  };
}
