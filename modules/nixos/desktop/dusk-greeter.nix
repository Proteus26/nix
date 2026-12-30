{
  config,
  lib,
  pkgs,
  inputs,
  hostspec,
  ...
}:

let
  cfg = config.features.desktop.dusk-greeter;
  withDrm = import ../hardware/with-drm-devices.nix { inherit pkgs; };
in
{
  imports = [ inputs.dusk.nixosModules.greeter ];

  options.features.desktop.dusk-greeter.enable =
    lib.mkEnableOption "dusk greeter (greetd login screen matching dusk's lock screen)";

  config = lib.mkIf cfg.enable {
    # pkexec, for programs that ask for admin rights through polkit.
    security.polkit.enablePkexecWrapper = true;

    services.dusk-greeter = {
      enable = true;
      user = hostspec.username;
      session = "mango-uwsm";
      compositor = "${lib.getExe withDrm} ${lib.getExe' config.programs.mango.package "mango"}";
      numlock = true;
      cursorTheme = {
        package = pkgs.apple-cursor;
        name = "macOS";
        size = 20;
      };
      settings.wallpaper.path = "${../../home/assets/pictures/mayforest.jpg}";
    };
  };
}
