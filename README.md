# bfg9k
NixOS configuration for the HP ProBook 440 G8.

## Layout
Every Nix file in `modules/` is a flake-parts module, discovered by import-tree.
Features publish `flake.modules.nixos.<feature>` and/or
`flake.modules.homeManager.<feature>`; related system and user settings live together.
The feature list in `modules/hosts/bfg9k.nix` selects each feature once and
assembles both layers. Home Manager remains integrated into NixOS (not a separate
profile to switch).

- `system/`: Nix, network, storage, locale, printing, CLI, identity
- `desktop/`: Hyprland, Noctalia, appearance, audio, authentication
- `apps/`: browser, documents, file management, media, AI, communication
- `shell/`: fish, terminals, tmux
- `development/`: toolchain, Git
- `hosts/`: host feature selection and exact laptop hardware settings
- `optional/`: inactive Emacs, games, MPD and Pywalfox features

Noctalia's current settings are kept as TOML in `modules/desktop/noctalia/config.toml`.
Hyprland Lua dotfiles remain independently managed in `~/.config/hypr`.
Add an existing optional feature to the host list to enable it.

## Evaluate and switch
New files must be visible to the flake (stage them first, or evaluate the path flake).
```sh
nix eval --raw "path:$PWD#nixosConfigurations.bfg9k.config.system.build.toplevel.drvPath"
sudo nixos-rebuild build --flake "path:$PWD#bfg9k"
sudo nixos-rebuild switch --flake "path:$PWD#bfg9k"
```
