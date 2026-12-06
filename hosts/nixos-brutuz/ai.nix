# AI-specific configuration for nixos-brutuz (main desktop)
#
# This file is imported by hosts/nixos-brutuz/programs.nix.
# It provides additional GPU and model serving configuration.
#
{
  username,
  ...
}:
{

  # Import LXC isolation module for container support
  imports = [
    ../../modules/lxc-isolation/ai-isolation.nix
  ];

}
