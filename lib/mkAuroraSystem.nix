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
  pkgs = inputs.nixpkgs;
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
    # Aurora Apple Silicon hardware, using Aurora's pinned packages
    aurora.nixosModules.hardware

    # Aurora packages (including patched fprintd)
    {
      nixpkgs.overlays = [
        aurora.overlays.default
      ];
    }

    # Aurora Touch ID / Secure Enclave
    (aurora.outPath + "/modules/sep.nix")

    # Your existing NixOS configuration
    ../config/nixos-configuration.nix

    # Host configuration
    ../hosts/${hostName}/machine.nix
    ../hosts/${hostName}/programs.nix

    # Existing integrations
    inputs.agenix.nixosModules.default
    inputs.stylix.nixosModules.default
    inputs.home-manager.nixosModules.home-manager

    # Home Manager configuration
    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = false;

        users.${username}.imports = [
          inputs.nvf.homeManagerModules.default
          ../home-manager/home.nix
        ]
        ++ (
          if runsVMs then
            [
              ../modules/home-manager/kvm.nix
            ]
          else
            [ ]
        );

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

          hyprlandConfig = ../hosts/${hostName}/hyprland.lua;
          hyprlockLayout = import ../hosts/${hostName}/hyprlock-layout.nix;
        };
      };
    }

    # Nix registry
    {
      nix.registry.nixpkgs.flake = pkgs.lib.mkDefault pkgs;
    }
  ];
}
