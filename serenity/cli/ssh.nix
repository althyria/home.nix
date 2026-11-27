{...}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    
    settings = {
      #
      # Physical Machines
      #

      "dns1" = {
        hostname = "dns1.home.arpa";
        user = "admin";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # pi-hole

      "kanto" = {
        hostname = "kanto.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # proxmox

      #
      # Towns
      #

      "palette" = {
        hostname = "palette.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      "celadon" = {
        hostname = "celadon.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # multimedia stack

      "vermilion" = {
        hostname = "vermilion.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # traefik + authelia + crowdsec


      "lavender" = {
        hostname = "lavender.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      #
      # Routes
      #

      "route1" = {
        hostname = "route1.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # personal website

      "route2" = {
        hostname = "route2.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # persistent irc

      #
      # Repositories
      #

      "althyria-github" = {
        hostname = "github.com";
        user = "git";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      #
      # Miscellaneous
      #

      "remarkable" = {
        hostname = "10.11.99.1";
        user = "root";
        identityFile = "/home/serenity/.ssh/remarkable";
      };

      "turing" = {
        hostname = "turing.une.edu.au";
        user = "jwils254";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };
    };
  };
}
