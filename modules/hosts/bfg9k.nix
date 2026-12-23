{
  config,
  inputs,
  lib,
  ...
}:
let
  features = [
    "bfg9k-hardware"
    "identity"
    "nix"
    "locale"
    "network"
    "storage"
    "cli"
    "printing"
    "appimage"
    "hyprland"
    "noctalia"
    "appearance"
		"games"
    "audio"
    "authentication"
    "browser"
    "files"
    "study"
    "media"
    "communication"
    "ai"
    "development"
    "git"
    "fish"
    "terminals"
    "tmux"
		"laptop-power"
  ];

  aspects = config.flake.modules;
  select =
    class:
    let
      modules = aspects.${class} or { };
    in
    map (name: modules.${name}) (lib.filter (name: builtins.hasAttr name modules) features);
  unknown = lib.filter (
    name:
    !(
      builtins.hasAttr name (aspects.nixos or { }) || builtins.hasAttr name (aspects.homeManager or { })
    )
  ) features;
in
{
  flake.nixosConfigurations.bfg9k =
    assert lib.assertMsg (
      unknown == [ ]
    ) "Unknown bfg9k features: ${lib.concatStringsSep ", " unknown}";
    inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = select "nixos" ++ [
        inputs.home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.zhori.imports = select "homeManager";
          };
        }
      ];
    };
}
