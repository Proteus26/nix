{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.features.desktop.mango;
  withDrm = import ../hardware/with-drm-devices.nix { inherit pkgs; };
  mango = lib.hiPrio (
    pkgs.writeShellScriptBin "mango" ''
      exec ${lib.getExe withDrm} ${lib.getExe' config.programs.mango.package "mango"} "$@"
    ''
  );
in
{
  options.features.desktop.mango.enable = lib.mkEnableOption "Mango compositor";

  config = lib.mkIf cfg.enable {
    # Also sets up the wlr/gtk portals and the session entry.
    programs.mango.enable = true;

    programs.uwsm = {
      enable = true;
      waylandCompositors.mango = {
        prettyName = "Mango";
        comment = "Mango compositor managed by UWSM";
        binPath = "${mango}/bin/mango";
      };
    };

    # Screen sharing: pick a monitor or window from a menu.
    xdg.portal.wlr.enable = true;
    xdg.portal.wlr.settings.screencast = {
      chooser_type = "dmenu";
      chooser_cmd = "${lib.getExe pkgs.fuzzel} -d -p 'Share  '";
      max_fps = 60;
    };

    environment.systemPackages = [ mango ];

    features.desktop.portal.enable = true;
  };
}
