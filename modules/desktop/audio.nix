_: {
  flake.modules.nixos.audio =
    { pkgs, ... }:
    {
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
      };
      security.rtkit.enable = true;
      environment.systemPackages = with pkgs; [
        easyeffects
        pavucontrol
      ];
    };

  flake.modules.homeManager.audio =
    { pkgs, ... }:
    {
      services.mpris-proxy.enable = true;
      home.packages = with pkgs; [
        playerctl
        blueman
      ];
    };
}
