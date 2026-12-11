_: {
  flake.modules.nixos.network =
    { pkgs, ... }:
    {
      networking = {
        networkmanager.enable = true;
        firewall.checkReversePath = false;
        nameservers = [
          "1.1.1.1"
          "8.8.8.8"
        ];
      };
      services.tailscale.enable = true;
      environment.systemPackages = with pkgs; [
        wireguard-tools
        proton-vpn
      ];
    };
}
