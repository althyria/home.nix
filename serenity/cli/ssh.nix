{...}: {
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    
    settings = {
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

      # Repositories
      "althyria-github" = {
        hostname = "github.com";
        user = "git";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      # Physical Machines
      "bifrost" = {
        hostname = "bifrost.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      "nordri" = {
        hostname = "nordri.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      # Virtual Machines
      "naglfar" = {
        hostname = "naglfar.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      # LXC Containers
      "skuld" = {
        hostname = "skuld.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      "hermod" = {
        hostname = "hermod.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      "midgard" = {
        hostname = "midgard.home.arpa";
        user = "root";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };

      "heimdall" = {
        hostname = "heimdall.home.arpa";
        user = "serenity";
        identityFile = "/home/serenity/.ssh/serenity_sk";
      };
    };
  };
}
