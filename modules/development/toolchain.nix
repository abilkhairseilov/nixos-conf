_: {
  flake.modules.nixos.development =
    { pkgs, ... }:

    {
      environment.systemPackages = with pkgs; [
        gcc
        cmake
        tree-sitter
        uv

        tinymist
        nixd
        nixfmt
        lua-language-server

        # docs
        typst
        pandoc

      ];

      programs = {
        nix-ld = {
          enable = true;
          libraries = with pkgs; [
            stdenv.cc.cc.lib
            libjpeg
            wayland-scanner
            python314Packages.pillow
            pkg-config
            zlib
            openssl
            libffi
            glibc

          ];
        };
      };
    };

  flake.modules.homeManager.development =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.helix ];
    };
}
