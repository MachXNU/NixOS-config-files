{
  osConfig,
  inputs,
  lib,
  pkgs,
  isWork,
  isLinux,
  ...
}:

{
  imports = [
    ./fastfetch.nix
    ./git.nix
    ./neovim.nix
    ./nvf.nix
    ./nh.nix
    ./ranger.nix
    ./ssh.nix
    ./zsh.nix
  ];

  home.packages =
    with pkgs;
    [
      bat
      file
      home-manager
      tree
      htop
      jq
      zip
      unzip
      usbutils
      restic
      fzf
      inputs.agenix.packages.${pkgs.system}.default
    ]
    ++ lib.optionals isLinux [
      efibootmgr
      cifs-utils
    ]
    ++ lib.optionals isWork [
      samba
      typst
    ]
    ++ lib.optionals osConfig.my.ai.enable [
      goose-cli
    ];

  home.shellAliases = {
    svim = "sudo -E ${pkgs.vim}/bin/vim";
  };
}
