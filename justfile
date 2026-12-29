# Where our own flakes come from: local checkouts in ~/.repo, our forgejo, or github as locked.
source := "local"
forgejo := "https://git.0x3b.sh/serenity"
own_flakes := "nixvim-config wezterm-config xmonad-config"

default:
    @just --list

# Switch to our configuration, e.g. `just switch` or `just source=github switch`.
switch: (_home-manager "switch")

build: (_home-manager "build")

# Lock our own flakes to what is on GitHub, after pushing them.
update-own:
    nix flake update {{own_flakes}}

_home-manager COMMAND:
    #!/usr/bin/env bash
    set -euo pipefail
    overrides=()

    if [ "{{source}}" = local ]; then
      for flake in {{own_flakes}}; do
        checkout="$HOME/.repo/$flake"

        if [ -d "$checkout" ]; then
          overrides+=(--override-input "$flake" "git+file://$checkout")
        else
          echo "$flake: no local checkout, using github" >&2
        fi
      done
    elif [ "{{source}}" = forgejo ]; then
      for flake in {{own_flakes}}; do
        overrides+=(--override-input "$flake" "git+{{forgejo}}/$flake.git")
      done
    elif [ "{{source}}" != github ]; then
      echo "source must be local, forgejo or github" >&2
      exit 1
    fi

    home-manager {{COMMAND}} --flake . "${overrides[@]}"
