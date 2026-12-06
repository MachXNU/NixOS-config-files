{
  lib,
  config,
  ...
}:

{
  options.my.ai.isolation.enable = lib.mkEnableOption "AI workload containerization";

  config = {
    my.ai.isolation.enable = config.my.ai.enable;

    virtualisation.lxc.enable = lib.mkIf config.my.ai.isolation.enable true;

    virtualisation.lxc.unprivilegedContainers = lib.mkIf config.my.ai.isolation.enable true;
  };
}
