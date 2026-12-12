{
  config,
  user,
  ...
}:

{
  imports = [ ./ntfy.nix ];

  age.secrets.grafana.rekeyFile = ./grafana.age;
  systemd.services.grafana.serviceConfig.EnvironmentFile = config.age.secrets.grafana.path;

  services.grafana = {
    # https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana
    enable = true;
    openFirewall = true;

    settings = {
      server = {
        http_addr = "127.0.0.1";
        http_port = 3001;
        enforce_domain = true;
        enable_gzip = true;
        domain = "grafana.jacka.net.au";
        root_url = "https://grafana.jacka.net.au/";
      };

      security = {
        admin_user = user.name;
        admin_email = user.email;
        admin_password = "$__env{GRAFANA_ADMIN_PASSWORD}";
        secret_key = "$__env{GRAFANA_SECRET_KEY}";
      };

      analytics.reporting_enabled = false;
    };

    provision = {
      enable = true;
      alerting = {
        contactPoints.settings.contactPoints = [
          {
            name = "High Priority";
            receivers = [
              {
                uid = "eg704g92wy3uod";
                type = "webhook";
                settings = {
                  authorization_credentials = "$__env{GRAFANA_NTFY_AUTH_TOKEN}";
                  headers.Priority = "high";
                  url = "http://ntfy.jacka.net.au/grafana?template=grafana";
                };
              }
            ];
          }
          {
            name = "Normal Priority";
            receivers = [
              {
                uid = "eg6zx34xg5on4c";
                type = "webhook";
                settings = {
                  authorization_credentials = "$__env{GRAFANA_NTFY_AUTH_TOKEN}";
                  url = "http://ntfy.jacka.net.au/grafana?template=grafana";
                };
              }
            ];
          }
          {
            name = "Low Priority";
            receivers = [
              {
                uid = "bg704ay5zbta8c";
                type = "webhook";
                settings = {
                  authorization_credentials = "$__env{GRAFANA_NTFY_AUTH_TOKEN}";
                  headers.Priority = "low";
                  url = "http://ntfy.jacka.net.au/grafana?template=grafana";
                };
              }
            ];
          }
        ];

        policies.settings.policies = [
          {
            receiver = "High Priority";
            group_by = [
              "grafana_folder"
              "alertname"
            ];
            group_wait = "10s";
            group_interval = "1m";
            repeat_interval = "10m";
          }
          {
            receiver = "Normal Priority";
            group_by = [
              "grafana_folder"
              "alertname"
            ];
            group_wait = "30s";
            group_interval = "5m";
            repeat_interval = "4h";
          }
          {
            receiver = "Low Priority";
            group_by = [
              "grafana_folder"
              "alertname"
            ];
            group_wait = "30s";
            group_interval = "5m";
            repeat_interval = "4h";
          }
        ];
      };
    };
  };
}
