{pkgs, ...}: {
  # Lets programs find the fonts in our profile.
  fonts.fontconfig.enable = true;

  # Fisa Code has no emoji and few symbols, so these fill the gaps.
  home.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
  ];
}
