_: {
  flake.modules.nixos.authentication =
    { pkgs, ... }:
    {
      security.polkit.enable = true;
      services.gnome.gnome-keyring.enable = true;
      # Keep KeePassXC's system policy available to the Noctalia authentication agent.
      environment.etc."polkit-1/actions/org.keepassxc.KeePassXC.policy".source =
        "${pkgs.keepassxc}/share/polkit-1/actions/org.keepassxc.KeePassXC.policy";
    };

  flake.modules.homeManager.authentication =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.keepassxc ];
    };
}
