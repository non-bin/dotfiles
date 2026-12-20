{
  lib,
  config,
  pkgs,
  user,
  ...
}:

let
  cfg = config.custom.steam;
in
{
  options.custom.steam = {
    enable = lib.mkEnableOption "Steam";
    gamescope = lib.mkEnableOption "Steam autoboot";
  };

  config = lib.mkIf cfg.enable (
    {
      programs = {
        steam = {
          enable = true;
          remotePlay.openFirewall = true;
          dedicatedServer.openFirewall = true;
          localNetworkGameTransfers.openFirewall = true;
        };
        gamemode.enable = true;
      };
    }
    // lib.mkIf cfg.gamescope {
      programs = {
        gamescope = {
          enable = true;
          capSysNice = true;
        };
        steam.gamescopeSession.enable = true;
      };

      services = {
        xserver.enable = false;
        getty.autologinUser = user.name;
        greetd = {
          enable = true;
          settings = {
            default_session = {
              command = "${lib.getExe pkgs.gamescope} -W 1920 -H 1080 -f -e --xwayland-count 2 --hdr-enabled --hdr-itm-enabled -- steam -pipewire-dmabuf -gamepadui -steamdeck -steamos3 > /dev/null 2>&1";
              user = user.name;
            };
          };
        };
      };
    }
  );
}
