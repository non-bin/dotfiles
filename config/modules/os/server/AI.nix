{
  lib,
  config,
  pkgs,
  ...
}:

let
  cfg = config.custom.AI;
in
{
  options.custom.AI = {
    enable = lib.mkEnableOption "Model hosting and chat interface";
    package = lib.mkPackageOption pkgs "ollama" {
      default = null;
      example = pkgs.ollama-cuda;
    };
  };

  config = lib.mkIf cfg.enable {
    age.secrets.AI.rekeyFile = ./AI.age;
    services = {
      open-webui = {
        enable = true;
        port = 8083;
        host = "0.0.0.0";
        openFirewall = true;
        environmentFile = config.age.secrets.AI.path;

        environment = {
          # https://docs.openwebui.com/reference/env-configuration/
          # ENABLE_PERSISTENT_CONFIG = "False";
          # OFFLINE_MODE="True";

          ENABLE_VERSION_UPDATE_CHECK = "False";
          ANONYMIZED_TELEMETRY = "False";
          DO_NOT_TRACK = "True";
          SCARF_NO_ANALYTICS = "True";
        };
      };
      ollama = {
        enable = true;
        package = cfg.package;
        host = "0.0.0.0";
        port = 11434;
        modelsDir = "/mnt/appdata/AIModels";
        # loadModels = [ "hf.co/unsloth/Qwen3.5-4B-GGUF:Q4_K_M"];
        # syncModels = true;
      };
    };
  };
}

# Base models are raw predictors, "instruct" models have been post processed into a chat bot

# Qwen 2.5
# https://huggingface.co/collections/Qwen/qwen25

# Qwen 2.5 Long Context
# https://huggingface.co/collections/Qwen/qwen25-1m

# Qwen 3.5
# https://huggingface.co/collections/Qwen/qwen35
# hf.co/unsloth/Qwen3.5-4B-GGUF :Q4_K_M
