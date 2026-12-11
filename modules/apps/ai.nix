{ inputs, ... }: {
  flake.modules.homeManager.ai =
    { pkgs, ... }:
    {
      imports = [ inputs.codex-desktop-linux.homeManagerModules.default ];
      home.packages = [ pkgs.pi-coding-agent ];
      programs.codexDesktopLinux = {
        enable = true;
        linuxFeatures = [ ];
      };
    };
}
