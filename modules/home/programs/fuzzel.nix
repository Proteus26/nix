{ config, lib, ... }:

let
  cfg = config.features.home.programs.fuzzel;
in
{
  options.features.home.programs.fuzzel.enable = lib.mkEnableOption "fuzzel";

  config = lib.mkIf cfg.enable {
    # Catppuccin Mocha with the Mango border accent.
    programs.fuzzel = {
      enable = true;
      settings = {
        main = {
          font = "RobotoMono Nerd Font:size=12";
          width = 50;
          lines = 10;
          horizontal-pad = 20;
          vertical-pad = 14;
          inner-pad = 8;
          line-height = 22;
          layer = "overlay";
        };
        colors = {
          background = "1e1e2ef2";
          text = "cdd6f4ff";
          prompt = "04d1f9ff";
          placeholder = "7f849cff";
          input = "cdd6f4ff";
          match = "04d1f9ff";
          selection = "313244ff";
          selection-text = "cdd6f4ff";
          selection-match = "04d1f9ff";
          border = "04d1f9ff";
        };
        border = {
          width = 2;
          radius = 10;
        };
      };
    };
  };
}
