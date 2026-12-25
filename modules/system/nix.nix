_: {
  flake.modules.nixos.nix =
    { ... }:
    {
      nix = {
        settings = {
          experimental-features = [
            "nix-command"
            "flakes"
          ];
          auto-optimise-store = true;
          # Keep fallback builds from swamping the laptop's 8 GiB of RAM.
          max-jobs = 1;
          cores = 2;
        };
        gc = {
          automatic = true;
          dates = "weekly";
          options = "--delete-older-than 7d";
        };
      };
      nixpkgs.config.allowUnfree = true;
    };
}
