{ pkgs, ... }:
{
  programs.yazi = {
    enable = true;
    # plugins = with pkgs.yaziPlugins; {
    #   full-border = {
    #     package = full-border;
    #     # setup = true;
    #   };
    #   ouch = {
    #     package = ouch;
    #     setup = true;
    #   };
    #   sudo = {
    #     package = sudo;
    #     setup = true;
    #   };
    # };
  };
}
