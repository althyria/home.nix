{...}: {
  imports = [
    # Features
    ./cli
    ./editor
    ./desktop

    # User installed misc packages
    ./packages.nix
  ];

  # Allow unfree packages
  nixpkgs.config = {
    allowUnfree = true;
    allowUnfreePredicate = _: true;
  };

  # Configure our home environment.
  home = {
    username = "serenity";
    homeDirectory = "/home/serenity";

    # Environment valiables
    sessionVariables = {
      EDITOR = "nvim";
    };

    # Append directories to $PATH
    sessionPath = [
      "$HOME/.local/bin" # User scripts and executables
    ];
  };

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # Don't change this ...
  home.stateVersion = "26.05"; # Please read the comment before changing.
}
