
{
  inputs,
  self,
}:
{
  hostName ? "aurora",
  username ? "jb",
  headless ? false,
  runsVMs ? false,
}:

let
  aurora = inputs.aurora;
  system = "aarch64-linux";
  pkgs = aurora.inputs.nixpkgs;
in

pkgs.lib.nixosSystem {
  inherit system;

  specialArgs = {
    inherit
      inputs
      self
      headless
      hostName
      username
      runsVMs
      ;

    isAppleSilicon = true;
  };

  modules = [
    # Apple Silicon support
    aurora.inputs.apple-silicon.nixosModules.default
    aurora.nixosModules.default

    # Installer layout and installed-system integration
    aurora.nixosModules.image
    aurora.nixosModules.installed

    # Aurora package overlays
    {
      nixpkgs.overlays = [
        aurora.inputs.apple-silicon.overlays.default
        aurora.overlays.default
      ];

      nix.registry.nixpkgs.flake =
        pkgs.lib.mkDefault pkgs;
    }

    # Your shared NixOS configuration
    ../config/nixos-configuration.nix

    # Aurora-specific host configuration
    ../hosts/${hostName}/machine.nix
    ../hosts/${hostName}/programs.nix

    # Existing integrations
    inputs.agenix.nixosModules.default
    inputs.stylix.nixosModules.default

    # Home Manager
    inputs.home-manager.nixosModules.home-manager

    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = false;

        users.${username}.imports = [
          inputs.nvf.homeManagerModules.default
          ../home-manager/home.nix
        ]
        ++ (if runsVMs then [
          ../modules/home-manager/kvm.nix
        ] else [ ]);

        extraSpecialArgs = {
          inherit
            inputs
            headless
            hostName
            username
            runsVMs
            ;

          isAppleSilicon = true;
          homeDirectory = "/home/${username}";
          isLinux = true;
          isWork = false;

          hyprlandConfig =
            ../hosts/${hostName}/hyprland.lua;

          hyprlockLayout =
            import ../hosts/${hostName}/hyprlock-layout.nix;
        };
      };
    }
  ];
}

