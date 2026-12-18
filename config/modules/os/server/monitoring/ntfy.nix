{
  config,
  lib,
  ...
}:

let
  cfg = config.custom.monitoring;
in
lib.mkIf cfg.enable {
  age.secrets.ntfy.rekeyFile = ./ntfy.age;

  services.ntfy-sh = {
    enable = true;
    environmentFile = config.age.secrets.ntfy.path;
    settings = {
      base-url = cfg.ntfy.baseUrl;
      listen-http = "[::1]:${toString cfg.ntfy.port}";
      auth-default-access = "deny-all";
      enable-signup = false;
      auth-access = [
        "*:up*:write-only" # For UnifiedPush
        "user:*:read-write"
      ];
      enable-login = true;
      require-login = true;
    };
    nginx.port = cfg.ntfy.port;
  };
}
