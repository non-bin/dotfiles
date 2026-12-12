{
  config,
  user,
  ...
}:

{
  imports = [ ./ntfy.nix ];

  age.secrets.grafanaSecret = {
    rekeyFile = ./grafanaSecret.age;
    owner = "grafana";
  };
  age.secrets.grafanaPassword = {
    rekeyFile = ./grafanaPassword.age;
    owner = "grafana";
  };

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
        admin_password = "$__file{${config.age.secrets.grafanaPassword.path}}";
        secret_key = "$__file{${config.age.secrets.grafanaSecret.path}}";
      };

      analytics.reporting_enabled = false;
    };
  };
}
