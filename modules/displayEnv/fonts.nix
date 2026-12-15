{ pkgs, ... }:
{
  # Fonts previously provided by Stylix. Kept here so they remain available
  # after disabling Stylix.
  fonts = {
    packages = with pkgs; [
      nerd-fonts.iosevka-term
      nerd-fonts.iosevka-term-slab
      nerd-fonts.zed-mono
    ];

    fontconfig.defaultFonts = {
      serif = [ "IosevkaTermSlab Nerd Font" ];
      sansSerif = [ "ZedMono Nerd Font" ];
      monospace = [ "IosevkaTerm Nerd Font" ];
    };
  };
}
