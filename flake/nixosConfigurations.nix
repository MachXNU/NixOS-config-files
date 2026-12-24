{ inputs, self, ... }:

let
  mkSystem = import ../lib/mkSystem.nix {
    inherit inputs self;
    nixpkgs = inputs.nixpkgs;
  };
  mkVMSystem = import ../lib/mkVMSystem.nix {
    inherit inputs self;
    nixpkgs = inputs.nixpkgs;
  };
  mkAuroraSystem = import ../lib/mkAuroraSystem.nix {
    inherit inputs self;
  };
in
{
  flake.nixosConfigurations = {
    nixos-vm = mkSystem {
      system = "aarch64-linux";
      hostName = "nixos-vm";
      headless = true;
    };

    nixos-laptop = mkSystem {
      system = "x86_64-linux";
      hostName = "nixos-laptop";
    };

    nixos-brutuz = mkSystem {
      system = "x86_64-linux";
      hostName = "nixos-brutuz";
      runsVMs = true;
    };
    nixos-m1pro = mkSystem {
      system = "aarch64-linux";
      hostName = "nixos-m1pro";
      isAppleSilicon = true;
    };
    nixos-aurora-j604 = mkAuroraSystem {
      hostName = "nixos-aurora-j604";
    };
  };
}
