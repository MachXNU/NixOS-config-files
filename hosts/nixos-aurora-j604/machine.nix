{ lib, ... }: {
  fileSystems = {
    "/" = {
      device = "/dev/disk/by-uuid/d88beba4-826d-5e1e-bba8-b632ccfa92c4";
      fsType = "btrfs";
      options = [
        "subvol=root"
        "compress=zstd:1"
        "ssd"
        "discard=async"
        "space_cache=v2"
      ];
    };

    "/home" = {
      device = "/dev/disk/by-uuid/d88beba4-826d-5e1e-bba8-b632ccfa92c4";
      fsType = "btrfs";
      options = [
        "subvol=home"
        "compress=zstd:1"
        "ssd"
        "discard=async"
        "space_cache=v2"
      ];
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/2025cecd-807c-5835-9ad4-e547cfdeb279";
      fsType = "ext4";
    };

    "/boot/efi" = {
      device = "/dev/disk/by-uuid/64AA-96A5";
      fsType = "vfat";
      options = [
        "fmask=0022"
        "dmask=0022"
      ];
    };
  };

  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;
  boot.loader.efi.efiSysMountPoint = "/boot/efi";
}
