{ config, lib, ... }:

let
  cfg = config.features.home.programs.easyeffects;
in
{
  options.features.home.programs.easyeffects.enable = lib.mkEnableOption "EasyEffects audio effects";

  config = lib.mkIf cfg.enable {
    services.easyeffects.enable = true;
  };
}
