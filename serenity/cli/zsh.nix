{
  config,
  inputs,
  ...
}: {
  imports = [
    ./starship.nix
  ];
  # Shell
  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";

    # Completion definitions.
    enableCompletion = true;

    # Fish-like fast autosuggestions.
    autosuggestion = {
      enable = true;
      # how suggestions should be generated
      strategy = [
        "history"
        "completion"
      ];
    };

    # Enable syntax highlighting.
    syntaxHighlighting.enable = true;

    # Configure zsh history.
    history = {
      size = 20000;
      save = 20000;

      ignoreSpace = true;
      ignoreAllDups = true;
      saveNoDups = true;
      findNoDups = true;
      share = true;

      path = "${config.xdg.configHome}/zsh/.zsh_history";
    };

    # Content to be added to .zshrc
    initContent = /* sh */ ''
	      export PATH=$HOME/.local/bin:$PATH

        # only run in wezterm terminal emulator
        if [[ -n "$WEZTERM_PANE" ]]; then
          source "$WEZTERM_SHELL_INTEGRATION" 2>/dev/null

          chpwd() {
            local repo
            repo=$(git rev-parse --show-toplevel 2>/dev/null)
            if [[ -n "$repo" ]]; then
              wezterm cli set-tab-title "$(basename "$repo")" 2>/dev/null
            else
              wezterm cli set-tab-title "" 2>/dev/null
            fi
          }

          chpwd
        fi
      '';

    # Enable antidote plugin manager.
    antidote = {
      enable = true;

      # Install required plugins.
      plugins = [
        "Aloxaf/fzf-tab"
        "jeffreytse/zsh-vi-mode"
      ];
    };

    # Configure our aliases.
    shellAliases = {
      # single letter aliases
      c = "clear";

      # double letter aliases
      vi = "nvim";
      ls = "ls --color=auto";
      la = "ls -a";
      ll = "ls -l";
      tp = "trash-put";
      wc = "ssh -t hermod 'tmux new -A -s weechat'";
      wl = "wezterm cli list";
      gn = "xset dpms force off";

      # triple letter aliases
      lal = "ls -la";

      # misc aliases
      mkdir = "mkdir -p";
    };
  };
}
