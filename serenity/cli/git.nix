{pkgs, ...}: let
  email = "jasmine@althyria.dev";

  # Git needs to know which keys to trust before it can verify our signatures.
  allowedSigners = pkgs.writeText "git-allowed-signers" ''
    ${email} namespaces="git" sk-ssh-ed25519@openssh.com AAAAGnNrLXNzaC1lZDI1NTE5QG9wZW5zc2guY29tAAAAIE0BWFwhy1nzWlVf//Ly7kQ5V83IMqpEPXkUUMjoQMOgAAAAEnNzaDpqYXNtaW5lLXZlcmlmeQ==
  '';
in {
  programs.git = {
    enable = true;
    settings = {
      core.editor = "nvim";
      init.defaultBranch = "master";
      user = {
        name = "althyria";
        inherit email;
        signingkey = "/home/serenity/.ssh/serenity-verify_sk.pub";
      };
      gpg = {
        format = "ssh";
        ssh.allowedSignersFile = "${allowedSigners}";
      };
      commit.gpgsign = "true";
    };
  };
}
