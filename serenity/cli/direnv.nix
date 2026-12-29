{...}: {
  # The zsh hook lives in zsh-config, as home-manager doesn't manage our shell
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true; # Cached `use nix` and `use flake`
  };
}
