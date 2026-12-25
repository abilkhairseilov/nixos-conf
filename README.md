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

## Prebuilt kernel and system

`bfg9k` uses the stock NixOS `linuxPackages_latest`. Both that kernel and the
standard `linuxPackages` kernel at the current lock were available from
`cache.nixos.org`. Custom kernels and patches can require a build; CachyOS is
worth trying for a specific performance goal, not to avoid compilation here.
Local builds are limited to one job with two build cores; a single large job
can still run out of RAM.

[Prebuild bfg9k](.github/workflows/prebuild.yml) builds the exact locked `master`
checkout on GitHub Actions, including Home Manager, and publishes the resulting
system closure to Cachix. To enable it:

1. Create a Cachix cache and a scoped write token. Use a private cache if you
   don't want generated host and user configuration to be public. Never put
   secrets in Nix store outputs, even with a private cache.
2. In GitHub Actions settings, add the repository variable `CACHIX_CACHE_NAME`
   and the repository secret `CACHIX_AUTH_TOKEN`. Push to `master` or run the
   workflow manually on `master`.
3. Set `CACHE_NAME` and `CACHE_PUBLIC_KEY` below using the cache name and its
   public signing key from Cachix. For a private cache, also configure Cachix
   read authentication for the laptop's Nix daemon before switching.

After publication succeeds, run this from a clean checkout of that same commit:

```sh
sudo nixos-rebuild switch --flake .#bfg9k --max-jobs 0 \
  --option extra-substituters "https://${CACHE_NAME}.cachix.org" \
  --option extra-trusted-public-keys "$CACHE_PUBLIC_KEY"
```

`--max-jobs 0` prevents local compilation: if the laptop can't substitute a
required path and no remote builder is configured, the switch fails instead of
building it locally. Keep some free disk space for downloads; caching saves
build resources, not installed store space.
