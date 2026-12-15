{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # frigate  # temporarily disabled: dependency python3.13-grain fails its tests with pytest 9
    moonlight-qt
    vlc
    librewolf
    # tidal-hifi
    cliamp
  ];
}
