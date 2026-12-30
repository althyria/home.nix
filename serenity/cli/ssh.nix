{...}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    
    settings = {
      # Unlock a key once per login, the agent holds it from then on.
      "*".addKeysToAgent = "yes";

      # We only forward our agent to NixOS hosts, where sudo asks it for a YubiKey touch.

      #
      # Physical Machines
      #

      "dns1" = {
        hostname = "dns1.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # pi-hole

      #
      # Regions
      #

      "kanto-root" = {
        hostname = "kanto.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      }; # pve1

      "kanto-serenity" = {
        hostname = "kanto.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      #
      # Towns
      #

      "celadon" = {
        hostname = "celadon.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # multimedia stack

      "vermilion" = {
        hostname = "vermilion.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # traefik + authelia + crowdsec

      "saffron" = {
        hostname = "saffron.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # opengist + forgejo

      #
      # Routes
      #

      "route1" = {
        hostname = "route1.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # opencloud

      "route2" = {
        hostname = "route2.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # immich

      "route3" = {
        hostname = "route3.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # vaultwarden

      "route4" = {
        hostname = "route4.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
        forwardAgent = true;
      }; # borg

      #
      # Repositories
      #

      # git.0x3b.sh leads to Traefik, so SSH goes to saffron itself.
      "forgejo" = {
        hostname = "saffron.home.arpa";
        user = "forgejo";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      "althyria-github" = {
        hostname = "github.com";
        user = "git";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      "althyria-codeberg" = {
        hostname = "codeberg.org";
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
