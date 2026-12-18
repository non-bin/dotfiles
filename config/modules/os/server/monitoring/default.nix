{
  lib,
  ...
}:

{
  imports = [
    ./prometheus.nix
    ./grafana.nix
    ./ntfy.nix
  ];

  # TODO:
  # https://github.com/prometheus-community/PushProx
  # https://prometheus.io/docs/prometheus/latest/prometheus_agent/

  options.custom.monitoring = {
    enable = lib.mkEnableOption "Prometheus, Grafana, & Ntfy";

    prometheus = lib.mkOption {
      type = lib.types.submodule {
        options = {
          scrapeSelf = lib.mkOption {
            type = lib.types.bool;
            default = true;
            example = false;
            description = "Whether to add an entry to scrape Prometheus' self-provided metrics.";
          };

          addToGrafana = lib.mkOption {
            type = lib.types.bool;
            default = true;
            example = false;
            description = "Whether to add an entry to scrape Prometheus' self-provided metrics.";
          };

          nodeExporter = lib.mkOption {
            type = lib.types.bool;
            default = true;
            example = false;
            description = "Whether to enable and add the node scraper to Prometheus.";
          };

        };
      };
    };

    grafana = lib.mkOption {
      type = lib.types.submodule {
        options = {
          baseUrl = lib.mkOption {
            type = lib.types.str;
            example = "https://grafana.jacka.net.au/";
            description = "The url Grafana will redirect to.";
          };

          ntfyTopic = lib.mkOption {
            type = lib.types.str;
            default = "grafana";
            example = "server1";
            description = "The ntfy topic Grafana will publish to.";
          };
        };
      };
    };

    ntfy = lib.mkOption {
      type = lib.types.submodule {
        options = {
          port = lib.mkOption {
            type = lib.types.int;
            default = 2586;
            description = "What port ntfy should serve it's http server on.";
          };

          baseUrl = lib.mkOption {
            type = lib.types.str;
            example = "https://ntfy.jacka.net.au/";
            description = "The url ntfy will use for attachments, email, iOS notifications, and Matrix Push Gateway.";
          };

          addToGrafana = lib.mkOption {
            type = lib.types.bool;
            default = true;
            example = false;
            description = "Whether to add default ntfy policies and contact points to Prometheus.";
          };
        };
      };
    };
  };
}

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
