{pkgs, ...}: {
  # Desktop notifications. D-Bus starts dunst when something sends one, as we have no systemd.
  services.dunst = {
    enable = true;

    settings = {
      global = {
        font = "Fisa Code 10";
        origin = "top-right";
        offset = "(16, 40)";
        frame_width = 2;
        separator_color = "frame";
        background = "#32302f";
        foreground = "#d4be98";
        frame_color = "#7daea3";
      };

      urgency_critical.frame_color = "#ea6962";
    };
  };

  # Says when the YubiKey waits for a touch. xmonad starts it.
  home.packages = [pkgs.yubikey-touch-detector];
}
