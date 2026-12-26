{ inputs, pkgs, ... }:

{
  programs.concord = {
    enable = true;
    package = inputs.concord.packages.${pkgs.system}.default;

    settings = {
      credentials.store = "keychain";
    };
  };
}
