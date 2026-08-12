# Jasmine's Desktop Environment
My [Home Manager](https://github.com/nix-community/home-manager) configuration files.

> This repo is often neglected and doesn't necessarily follow best practices.
> I recommend only using this repo for inspiration.

## Preview
![screenshot](assets/2026-08-12-142040_2560x1440_scrot.png)

## Features
Key infra handled by independent flakes for portability.
- [neovim](https://github.com/althyria/nixvim-config)
- [wezterm](https://github.com/althyria/wezterm-config)
- [xmonad](https://github.com/althyria/xmonad-config)

## FAQ
* **What is nix?**  
Nix is a tool that takes a unique approach to package management and system configuration.
* **Nix benefits**  
Nix is reproducible, declarative and reliable.
* **Why flakes?**  
Flakes allow you to specify your code's dependencies (e.g. remote Git repositories) in a declarative way,
simply by listing them inside a flake.nix file.

## Credit
* [fortuneteller2k/nix-config](https://github.com/fortuneteller2k/nix-config)
* [javacafe01/nix-config](https://github.com/javacafe01/nix-config)
