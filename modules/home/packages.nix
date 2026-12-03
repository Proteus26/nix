{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.features.home.packages;

  # NVIDIA's explicit sync makes Mango drop OBS's projector (Wayland protocol error).
  obs-nosync = pkgs.symlinkJoin {
    name = "obs-studio-nosync";
    paths = [ pkgs.obs-studio ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      rm $out/bin/obs
      makeWrapper ${pkgs.obs-studio}/bin/obs $out/bin/obs --set __NV_DISABLE_EXPLICIT_SYNC 1
    '';
  };
in
{
  options.features.home.packages.enable = lib.mkEnableOption "user packages";

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      # Dev tools
      docker-compose
      docker-buildx
      tree-sitter
      neovim
      tmux
      nil
      nixfmt
      lua-language-server
      stylua
      shfmt
      shellcheck
      statix

      # Languages
      gcc
      gnumake
      cmake
      ninja
      pkg-config
      clang-tools
      bear
      gdb
      gtest
      gtest.dev
      go
      gopls
      delve
      gotools
      golangci-lint
      maven
      gradle
      jdt-language-server
      google-java-format
      kotlin
      kotlin-language-server
      ktlint
      elan
      dafny
      python3
      pyright
      ruff
      rustup
      openssl
      nodejs_24
      bun
      pnpm
      typescript
      typescript-language-server

      # CLI tools
      wget
      unzip
      unrar
      eza
      ripgrep
      wireguard-tools
      jq
      playerctl
      ffmpeg
      uv
      lsof

      # WM / Desktop related
      hyprpicker
      wl-clipboard
      libnotify
      nwg-look

      # Apps
      vesktop
      yazi
      nautilus
      file-roller
      qbittorrent
      ghidra
      onlyoffice-desktopeditors
      stremio-linux-shell
      pavucontrol
      eiskaltdcpp
      krita
      claude-code
      antigravity-acp
      qimgv
      obs-nosync
    ];
  };
}
