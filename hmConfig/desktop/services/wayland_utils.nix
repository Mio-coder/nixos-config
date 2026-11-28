{
  pkgs,
  lib,
  config,
  ...
}: {
  config = lib.mkIf config.my.sway {
    # Wayland utilities used by bindings/menu
    home.packages = with pkgs; [
      playerctl
      pulseaudio
      wl-clipboard
      grim
      slurp
      swaybg
      libnotify
    ];
    services.swayosd.enable = true;
    services.mako = {
      enable = true;
      settings.default-timeout = 5000; # ms
    };
    programs.tofi = {
      enable = true;
      settings = {
        text-color = "#cdd6f4";
        prompt-color = "#f38ba8";
        selection-color = "#f9e2af";
        background-color = "#1e1e2e";
        outline-width = 0;
        border-width = 0;
        padding-left = "2%";
        padding-top = "2%";
      };
    };
  };
}
