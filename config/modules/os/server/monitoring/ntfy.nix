{
  config,
  ...
}:

{
  age.secrets.ntfy.rekeyFile = ./ntfy.age;

  services.ntfy-sh = {
    enable = true;
    environmentFile = config.age.secrets.ntfy.path;
    settings = {
      base-url = "https://ntfy.jacka.net.au";
      auth-file = "/var/lib/ntfy-sh/user.db";
      auth-default-access = "deny-all";
      enable-signup = false;
      auth-access = [
        "*:up*:write-only" # For UnifiedPush
        "user:*:read-write"
      ];
      enable-login = true;
      require-login = true;
    };
  };
}
