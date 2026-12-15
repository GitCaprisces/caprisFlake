{ ... }:
{
  imports = [
    ./nx.nix
    ./temp.nix
    ./packages

    ./nushell.nix
    ./razer.nix
    ./wshark.nix
    ./yazi.nix
    # ./fish.nix
    ./evolution.nix
    ./git.nix
    ./rust.nix
  ];
}
