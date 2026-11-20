{pkgs, ...}: {
  # Install packages to user environment.
  home.packages = with pkgs; [
    # Toolchains
    gcc
    jdk17
    python313

    # Typesetting
    pandoc
    texliveFull

    # University
    logisim
    libreoffice
    x2goclient

    # Miscellanious
    firefox
    gimp
    zathura
    orca-slicer
    mpv
  ];
}
