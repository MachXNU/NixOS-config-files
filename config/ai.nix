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
      environmentVariables = {
        OLLAMA_CONTEXT_LENGTH = "80000";
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_KV_CACHE_TYPE = "q8_0";
      };
    };

    environment.variables.OLLAMA_ORIGINS = lib.mkIf config.my.ai.enable "http://localhost:11434";
  };
}
