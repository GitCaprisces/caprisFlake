{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Rust toolchain
    # rustc
    # cargo
    rustfmt
    clippy

    # Additional Rust tools
    # rust-analyzer
    # cargo-watch
    # cargo-edit
  ];
}
