{...}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    
    settings = {
      #
      # Physical Machines
      #

      "bifrost" = {
        hostname = "bifrost.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # pi-hole

      "nordri" = {
        hostname = "nordri.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # proxmox

      #
      # Virtual Machines
      #

      "naglfar" = {
        hostname = "naglfar.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # multimedia stack

      #
      # LXC Containers
      #

      "skuld" = {
        hostname = "skuld.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # personal website

      "hermod" = {
        hostname = "hermod.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # persistent irc

      "midgard" = {
        hostname = "midgard.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # minecraft

      "heimdall" = {
        hostname = "heimdall.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # traefik + authelia + crowdsec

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
