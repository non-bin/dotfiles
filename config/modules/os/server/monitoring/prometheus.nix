{
  config,
  lib,
  ...
}:

let
  cfg = config.custom.monitoring;
in
lib.mkIf cfg.enable {
  services = {
    prometheus = {
      enable = lib.mkDefault true;

      exporters.node.enable = cfg.prometheus.nodeExporter;

      scrapeConfigs = [
        (lib.mkIf cfg.prometheus.nodeExporter {
          job_name = "node";
          scrape_interval = "1s";
          static_configs = [
            {
              targets = [ "localhost:${toString config.services.prometheus.exporters.node.port}" ];
            }
          ];
        })

        (lib.mkIf cfg.prometheus.scrapeSelf {
          job_name = "prometheus";
          static_configs = [
            {
              targets = [ "localhost:${toString config.services.prometheus.port}" ];
            }
          ];
        })
      ];
    };

    grafana.provision = lib.mkIf cfg.prometheus.addToGrafana {
      enable = true;
      datasources.settings.datasources = [
        {
          name = "Prometheus";
          type = "prometheus";
          url = "http://localhost:${toString config.services.prometheus.port}";
          isDefault = true;
          editable = false;
        }
      ];
    };
  };
}
