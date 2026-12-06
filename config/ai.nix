{
  lib,
  config,
  pkgs,
  headless,
  ...
}:

{
  options.my.ai = {
    enable = lib.mkEnableOption "AI model serving";

    optionalSystemPackages = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [ ];
      description = "Additional system packages for AI workloads";
    };
  };

  config = {
    # Enable AI by default on non-headless systems
    my.ai.enable = !headless;

    # AI configuration

    services.ollama = {
      enable = config.my.ai.enable;
      package = pkgs.ollama-cuda;
      modelsDir = "/var/lib/ollama/models";
    };

    environment.variables.OLLAMA_ORIGINS = lib.mkIf config.my.ai.enable "http://localhost:11434";
  };
}
