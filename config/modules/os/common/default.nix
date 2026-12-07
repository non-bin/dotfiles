{
  inputs,
  config,
  lib,
  pkgs,
  user,
  ...
}:

let
  gitRevision = inputs.self.shortRev or inputs.self.dirtyShortRev or "UNKNOWN";
in
{
  imports = [
    ./base.nix

    ./docker.nix
    ./agenix.nix
    ./oom.nix
  ];

  security.polkit = {
    enable = true;
    extraConfig = ''
      polkit.addRule(function(action, subject) {
        if (subject.isInGroup("wheel"))
          return polkit.Result.YES;
      });
    '';
  };

  networking = {
    networkmanager.enable = true;
    firewall = {
      enable = true;
      allowedTCPPorts = [
        5000 # nix run github:edolstra/nix-serve
      ];
      allowedUDPPorts = [
      ];
    };
  };

  system = {
    configurationRevision = gitRevision;
    nixos.tags = [ gitRevision ];
  };

  boot = {
    kernel = {
      sysctl."kernel.sysrq" = 1; # FIXME

      # Compressed RAM cache for swap pages
      sysfs.module.zswap.parameters = {
        enabled = true;
        compressor = "zstd";
        max_pool_percent = 20; # maximum percentage of RAM that zswap is allowed to use
        shrinker_enabled = true; # whether to shrink the pool proactively on high memory pressure
        accept_threshold_percent = 90; # hysteresis to refuse taking pages into zswap pool until it has sufficient space if the limit has been hit
      };
    };

    loader = {
      grub = {
        enable = true;
        configurationLimit = 50;
        memtest86 = {
          enable = lib.mkDefault true;
          params = [ "dark" ];
        };
        efiSupport = lib.mkDefault true;
        device = lib.mkDefault "nodev";
      };

      efi.canTouchEfiVariables = lib.mkDefault true;
      timeout = 1;
      # timestampFormat = "%F %H:%M"; # TODO https://github.com/NixOS/nixpkgs/pull/366958
    };
  };

  age.secrets.userPass.rekeyFile = ./userPass.age;
  users = {
    mutableUsers = false;

    users = {
      ${user.name} = {
        shell = pkgs.zsh;
        hashedPasswordFile = config.age.secrets.userPass.path;
      };

      root = {
        hashedPasswordFile = config.age.secrets.userPass.path;
        isSystemUser = true;
      };
    };
  };

  environment.pathsToLink = [ "/share/zsh" ]; # System package zsh completions

  programs = {
    gamemode.enable = true;
    bash.enable = true;
    zsh.enable = true;
    appimage = {
      enable = true;
      binfmt = true; # Run appimages directly
    };

    ssh.knownHosts = lib.mapAttrs (name: hostNames: {
      inherit hostNames;
      publicKey = user.sshKeys.${name};
    }) user.hosts;
  };

  fonts.packages = [ pkgs.nerd-fonts.caskaydia-cove ];

  services = {
    btrfs.autoScrub.enable = lib.mkDefault true;
    fwupd.enable = true;

    # Better getty
    kmscon = {
      enable = true;
      config = {
        font-size = 14;
        font-name = "CaskaydiaCove Nerd Font";
        hwRender = true;
      };
    };
  };
}
