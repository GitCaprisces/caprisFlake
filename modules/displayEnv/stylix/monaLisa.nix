{ pkgs, ... }:
{
  stylix = {
    polarity = "dark";
    base16Scheme = "${pkgs.base24-schemes}/share/themes/mona-lisa.yaml";
    image = ./../../../wpp/stillInWallpaperDim2.png;
  };
}
