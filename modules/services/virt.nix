{ config, pkgs, ... }:
let
vmSubnet = "192.168.122.0/24";
tsCgnat = "100.64.0.0/10";
tsIf = "tailscale0";
vmIf = "virbr0";
in
{
  programs.dconf.enable = true;
  users.users.capris.extraGroups = [ "libvirtd" ];

  environment.systemPackages = with pkgs; [
    iptables
    linphonePackages.linphone-desktop
    virt-manager
    virt-viewer
    spice-gtk
    spice-protocol
    virtio-win
    win-spice
    # adwaita-icon-theme
    # bottles
  ];
  # virt management
  virtualisation = {
    docker.enable = true;
    libvirtd = {
      enable = true;
      qemu = {
        swtpm.enable = true;
        # ovmf.enable = true;
        # ovmf.packages = [ pkgs.OVMFFull.fd ];
      };
      allowedBridges = [ "virbr0"];
    };
    spiceUSBRedirection.enable = true;
  };
  systemd.services.tailscale-vm-forward = {
description = "Allow tailnet access to libvirt VM network";
after = [ "libvirtd.service" "firewall.service" "tailscaled.service" ];
wants = [ "libvirtd.service" ];
wantedBy = [ "multi-user.target" ];
path = [ pkgs.iptables pkgs.nftables pkgs.gnugrep ];
serviceConfig = {
Type = "oneshot";
RemainAfterExit = true;
};
script = ''
iptables -C FORWARD -i ${tsIf} -o ${vmIf} -j ACCEPT 2>/dev/null \
|| iptables -I FORWARD -i ${tsIf} -o ${vmIf} -j ACCEPT
iptables -C FORWARD -i ${vmIf} -o ${tsIf} -j ACCEPT 2>/dev/null \
|| iptables -I FORWARD -i ${vmIf} -o ${tsIf} -j ACCEPT
iptables -C FORWARD -i wlp61s0 -o virbr0 -d 192.168.122.0/24 -j ACCEPT 2>/dev/null \
  || iptables -I FORWARD -i wlp61s0 -o virbr0 -d 192.168.122.0/24 -j ACCEPT

nft list chain ip libvirt_network forward | grep -q 'iifname "${tsIf}" oifname "${vmIf}"' \
      || nft insert rule ip libvirt_network forward iifname "${tsIf}" oifname "${vmIf}" accept
nft list chain ip libvirt_network forward | grep -q 'iifname "wlp61s0" oifname "virbr0"' \
  || nft insert rule ip libvirt_network forward iifname "wlp61s0" oifname "virbr0" ip daddr 192.168.122.0/24 accept
'';
};
  services.spice-vdagentd.enable = true;
}
