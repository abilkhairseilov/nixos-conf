_: {
  flake.modules.nixos.cli =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        usbutils
        curlFull
        wget
        ripgrep
        fd
        tree
        jq
        btop
        zip
        unzip
        inetutils
        bc
        rsync
        yq-go
      ];
      programs = {
        vim = {
          enable = true;
          package = pkgs.vim-full;
        };
        neovim.enable = true;
      };
    };
}
