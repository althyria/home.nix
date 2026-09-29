{...}: {
  programs.git = {
    enable = true;
    settings = {
      core.editor = "nvim";
      init.defaultBranch = "master";
      user = {
        name = "althyria";
        email = "jasmine@althyria.dev";
        signingkey = "/home/serenity/.ssh/serenity-verify_sk.pub";
      };
      gpg.format = "ssh";
      commit.gpgsign = "true";
    };
  };
}
