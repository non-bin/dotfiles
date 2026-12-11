{
  config,
  user,
  ...
}:

{
  age.secrets.grafanaSecret = {
    rekeyFile = ./grafanaSecret.age;
    owner = "grafana";
  };
  age.secrets.grafanaPassword = {
    rekeyFile = ./grafanaPassword.age;
    owner = "grafana";
  };

  services = {
    grafana = {
      # https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana
      enable = true;
      openFirewall = true;

      settings = {
        server = {
          http_addr = "127.0.0.1";
          http_port = 3000;
          enforce_domain = true;
          enable_gzip = true;
          # domain = "grafana.jacka.net.au";
          # root_url = "https://grafana.jacka.net.au/";
        };

        security = {
          admin_user = user.name;
          admin_email = user.email;
          admin_password = "$__file{${config.age.secrets.grafanaPassword.path}}";
          secret_key = "$__file{${config.age.secrets.grafanaSecret.path}}";
        };

        analytics.reporting_enabled = false;
      };

      provision = {
        enable = true;
        datasources.settings.datasources = [
          {
            name = "Prometheus";
            type = "prometheus";
            url = "http://${config.services.prometheus.listenAddress}:${toString config.services.prometheus.port}";
            isDefault = true;
            editable = false;
          }
        ];
      };
    };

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
          job_name = "prometheus";
          static_configs = [
            {
              targets = [ "localhost:${toString config.services.prometheus.port}" ];
            }
          ];
        }
      ];

      # services.prosody
      # xmpp-alerts= {
      #   enable = true;
      #   settings = {
      #     # Login details for the bot itself
      #     jid = "alertmanager@example.com";
      #     password = "PASSWORD";
      #     # (optional) command that produces the password
      #     # password_command: 'cat /run/secrets/foo'
      #     # (optional) connect to this XMPP server rather than looking it up via DNS SRV
      #     # xmpp_host: 'xmpp.example.com'
      #     # xmpp_port: 5222
      #     listen_address = "127.0.0.1";
      #     listen_port = 9199;
      #     # JID to send alerts to
      #     to_jid = "jelmer@example.com";
      #     # List of JIDs that are allowed to query alerts and set silences. Defaults to
      #     # to_jid.
      #     amtool_allowed = [];
      #     # to activate MUC (groupchat message)
      #     # muc: yes
      #     # muc_jid: "example@groups.domain.com"
      #     # muc_bot_nick: "PrometheusAlerts"

      #     # HTML message template as jinja2:
      #     # html_template: |
      #     #  <strong>{{ status.upper() }}</strong>: <i>{{ labels.alertname }}</i>
      #     #  {% if labels.host or labels.instance %} at {{ labels.host or labels.instance }}{% endif %}
      #     #  {% if annotations.message %}<br/>{{ annotations.message.replace("\n", "<br/>") }}{% endif %}
      #     #  {% if annotations.description %}<br/>{{ annotations.description }}{% endif %}
      #     #  <br/><a href="{{ generatorURL }}">Alert link</a>

      #     # Text message template as jinja2; defaults to html_template with tags stripped.
      #     # text_template: |
      #     #  {{ status.upper() }}: *{{ labels.alertname }}* at {{ labels.host or labels.instance }}:\
      #     #  {{ annotations.message }}. {{ generatorURL }}
      #   };
      # };

      # alertmanager = {
      #   enable = true;
      #   port = 9093;
      #   configuration = null;
      # };

      # https://wiki.nixos.org/wiki/Grafana_Loki
    };
  };
}
