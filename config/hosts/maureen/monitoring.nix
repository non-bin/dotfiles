{
  config,
  ...
}:

{
  custom.monitoring = {
    enable = true;
    grafana.baseUrl = "https://grafana.jacka.net.au/";
    ntfy.baseUrl = "https://ntfy.jacka.net.au/";
  };

  services.prometheus.exporters = {
    node.enabledCollectors = [ "systemd" ];
    nvidia-gpu.enable = true;
  };

  services.prometheus.scrapeConfigs = [
    {
      job_name = "nvidia";
      scrape_interval = "10s";
      static_configs = [
        {
          targets = [ "localhost:${toString config.services.prometheus.exporters.nvidia-gpu.port}" ];
        }
      ];
    }
  ];
}
