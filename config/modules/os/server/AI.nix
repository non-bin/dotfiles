{
  lib,
  config,
  ...
}:

let
  cfg = config.custom.AI;
in
{
  options.custom.AI = {
    enable = lib.mkEnableOption "Model hosting and chat interface";
  };

  config = lib.mkIf cfg.enable {
    age.secrets.open-webui.rekeyFile = ./open-webui.age;
    services = {
      open-webui = {
        enable = true;
        port = 8083;
        host = "0.0.0.0";
        openFirewall = true;
        environmentFile = config.age.secrets.open-webui.path;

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
        host = "0.0.0.0";
        port = 11434;
        modelsDir = "/mnt/appdata/AIModels";
        # loadModels = [ "qwen3.5:4b"];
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
