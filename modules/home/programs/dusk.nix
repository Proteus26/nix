{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

let
  cfg = config.features.home.programs.dusk;
  dusk = inputs.dusk.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  options.features.home.programs.dusk.enable =
    lib.mkEnableOption "dusk shell (bar, launcher, notifications, lock screen)";

  config = lib.mkIf cfg.enable {
    home.packages = [ dusk ];

    systemd.user.services.dusk = {
      Unit = {
        Description = "dusk - a lightweight Wayland shell";
        PartOf = [ "graphical-session.target" ];
        After = [ "graphical-session.target" ];
        # It is also the lock screen: never give up restarting it.
        StartLimitIntervalSec = 0;
      };
      Service = {
        ExecStart = lib.getExe' dusk "dusk";
        Restart = "on-failure";
        RestartSec = 1;
        # Apps started from the launcher belong to this unit. Leave them alone when dusk
        # restarts (every rebuild that updates it) or one of them runs out of memory.
        KillMode = "process";
        OOMPolicy = "continue";
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };

    # Read by ~/.config/mango/config.conf, which uses $dusk in its binds.
    # force: replaces the file that did this job before dusk was installed.
    xdg.configFile."mango/dusk.conf" = {
      force = true;
      text = ''
        # Written by ~/nix/modules/home/programs/dusk.nix
        var=dusk,${lib.getExe' dusk "dusk"} msg
      '';
    };
  };
}
