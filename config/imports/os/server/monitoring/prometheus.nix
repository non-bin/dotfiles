{
  config,
  ...
}:

{
  services = {
    prometheus = {
      enable = true;

      scrapeConfigs = [
        {
          job_name = "node";
          scrape_interval = "1s";
          static_configs = [
            {
              targets = [ "localhost:${toString config.services.prometheus.exporters.node.port}" ];
            }
          ];
        }

        {
          job_name = "nvidia";
          scrape_interval = "10s";
          static_configs = [
            {
              targets = [ "localhost:${toString config.services.prometheus.exporters.nvidia-gpu.port}" ];
            }
          ];
        }

        {
          job_name = "prometheus";
          static_configs = [
            {
              targets = [ "localhost:${toString config.services.prometheus.port}" ];
            }
          ];
        }
      ];
    };

    grafana.provision = {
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
