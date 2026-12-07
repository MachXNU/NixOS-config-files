{
  pkgs,
  ...
}:
{
  programs.ssh = {
    settings = {
      "bitbucket.it.keysight.com" = {
        user = "git";
        port = "7999";
        identityFile = "~/.ssh/id_ed25519_bitbucket_keysight";
        identitiesOnly = true;
      };
      "artifactorybbn.it.keysight.com" = {
        user = "jeanamad";
        identityFile = "~/.ssh/id_rsa_artifactorybbn";
        identitiesOnly = true;
      };
    };
  };
}
