{ config, lib, pkgs, ... }:

with lib;

let
  cfg = config.services.megasync;
in
{
  options.services.megasync = {
    enable = mkEnableOption "MEGA desktop sync client";
  };

  config = mkIf cfg.enable {
    # Install MEGA desktop application
    environment.systemPackages = with pkgs; [
      megasync
    ];

    # Auto-start MEGAsync for users
    systemd.user.services.megasync = {
      description = "MEGA Desktop Sync Client";
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.megasync}/bin/megasync";
        Restart = "on-failure";
        RestartSec = 3;
      };
    };
  };
}
