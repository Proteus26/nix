# Nix

NixOS + home-manager configuration for a Mango laptop (Intel + NVIDIA PRIME).

## Apply

- Full system, including home-manager (needs sudo): `nh os switch`
- Home only, no sudo: `nh home switch`

`nh` knows this flake's path (`programs.nh.flake`), so it can be run from anywhere.
Old generations are cleaned weekly by `nh clean` (keeps 5 and anything newer than 7 days).

## Layout

- `hosts/nix/` — host entry point: hardware config and the `features.*` toggles
- `modules/nixos/` — system modules, each gated by `features.<group>.<name>.enable`
- `modules/home/` — home-manager modules, gated by `features.home.*`
- `devshells/` — optional per-project dev environments

Mango's own config lives in `~/.config/mango` and is deliberately not managed here, except for `dusk.conf`,
which tells its keybinds where dusk is.

## Desktop shell

The bar, launcher, notifications, lock screen and login screen are dusk, built from
the last commit in `~/projects/shell`. To pick up new commits: `nix flake update dusk`, then `nh os switch`.

## Devshells

`devshells/default.nix` is empty by default; everyday tools live in `modules/home/packages.nix`.
Add a shell there, then enter it with `devshell <name>` (several names merge: `devshell a b`).
For a project, put `use devshell <name>...` in its `.envrc` and run `direnv allow`.

## Formatting

`nix fmt`
