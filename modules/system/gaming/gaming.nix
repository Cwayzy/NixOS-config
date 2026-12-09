{ inputs, ... }:
{
  flake.modules.nixos.gaming = { pkgs, ... }: {
    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      gamescopeSession.enable = true;
      # extraCompatPackages = [ pkgs.proton-ge-bin ];
      extraCompatPackages = [
        pkgs.proton-ge-bin   # latest from nixpkgs
        (pkgs.proton-ge-bin.overrideAttrs (old: rec {
          version = "GE-Proton9-20";
          toolName = "GE-Proton9-20";
          steamDisplayName = "GE-Proton9-20";
          src = pkgs.fetchzip {
            url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${version}/${version}.tar.gz";
            hash = "sha256-1twCv81KO1fcRcIb4H7VtAjtcKrX+DymsYdf885eOWo=";
          };
        }))
      ];

      protontricks.enable = true;
    };

    programs.gamemode.enable = true;

    environment.systemPackages = with pkgs; [
      heroic
      gamescope
    ];

    hardware.xone.enable = true;
  };

  flake.modules.nixos.sim-racing = { config, lib, pkgs, ... }:
    let
      multishift = pkgs.python3Packages.buildPythonApplication {
        pname = "hid-velocityone-multi-shift";
        version = "0.1.0";
        pyproject = true;
        src = inputs.multishift;
        build-system = [ pkgs.python3Packages.setuptools ];
        dependencies = with pkgs.python3Packages; [ evdev hidapi ];
        meta.mainProgram = "hid-velocityone-multi-shift";
      };
    in
    {
      boot.extraModulePackages = [ config.boot.kernelPackages.hid-tmff2 ];
      boot.kernelModules = [ "hid-tmff-new" ];
      boot.blacklistedKernelModules = [ "hid-thrustmaster" ];
      boot.extraModprobeConfig = ''
        options hid-tmff-new open_mode=0
      '';

      services.udev.packages = [ pkgs.oversteer ];
      environment.systemPackages = [ pkgs.oversteer ];

      hardware.uinput.enable = true;
      systemd.services.multishift = {
        description = "Turtle Beach VelocityOne Multi-Shift userspace driver";
        wantedBy = [ "multi-user.target" ];
        after = [ "systemd-udev-settle.service" ];
        serviceConfig = {
          ExecStart = lib.getExe multishift;
          Restart = "always";
          RestartSec = 3;
        };
      };
    };

  flake.modules.nixos.osu = { pkgs, ... }: {
    hardware.opentabletdriver = {
      enable = true;
      daemon.enable = true;
    };
    environment.systemPackages = with pkgs; [ osu-lazer-bin ];
  };
}
