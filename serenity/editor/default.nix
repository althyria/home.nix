{
  pkgs,
  inputs,
  ...
}: {
  home.packages =
    [
      # Our personal neovim configurations.
      inputs.nixvim-config.packages.x86_64-linux.default
    ]
    # Install jetbrains IDEs with plugins
    ++ (with inputs.nix-jetbrains-plugins.lib; [
      (buildIdeWithPlugins pkgs "idea" [
        "IdeaVIM"
        "gruvbox-material-dark"
      ])
    ]); # https://github.com/theCapypara/nix-jetbrains-plugins
}
