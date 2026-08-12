{inputs, ...}: {
  imports = [
    ./picom.nix
  ];

  home.packages = [
    inputs.wezterm-config.packages.x86_64-linux.default
    inputs.xmonad-config.packages.x86_64-linux.default
  ];
}
