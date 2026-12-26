{
  inputs,
  osConfig,
  lib,
  pkgs,
  isWork,
  isLinux,
  isAppleSilicon,
  ...
}:

{
  imports = [
    ./kitty.nix
    ./firefox
  ]
  ++ lib.optionals isWork [
    ./picoscope.nix
  ]
  ++ lib.optionals isLinux [
    ./luciole.nix
  ]
  ++ lib.optionals (!isWork) [
    ./concord.nix
  ];

  home.packages =
    with pkgs;
    [
      obsidian
    ]
    ++ lib.optionals isLinux [
      pavucontrol
      networkmanagerapplet
      thunar
      typer
    ]
    ++ lib.optionals isWork [
      thunderbird
      beamerpresenter-mupdf
    ]
    ++ lib.optionals (!isWork) [
      #blender
      #inputs.concord.packages.${pkgs.system}.default
    ]
    ++ lib.optionals (!isWork && isLinux) [
      telegram-desktop
      haruna
      ffmpeg
      tor-browser
    ]
    ++ lib.optionals (!isWork && isLinux && !isAppleSilicon) [
      davinci-resolve
    ]
    ++ lib.optionals (!isWork && !isLinux) [
      iina
    ]
    ++ lib.optionals (osConfig.my.ai.enable) [
      alpaca
      goose-desktop
    ];
}
