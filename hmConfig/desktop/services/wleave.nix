{
  pkgs,
  lib,
  config,
  ...
}: {
  config = lib.mkIf config.my.sway {
    programs.wleave = {
      enable = true;
      settings = {
        buttons = let
          icons = "${pkgs.wleave}/share/wleave/icons/";
        in [
          {
            label = "lock";
            action = "hyprlock";
            text = "Lock";
            keybind = "l";
            icon = icons + "lock.svg";
          }
          {
            label = "hibernate";
            action = "systemctl hibernate";
            text = "Hibernate";
            keybind = "h";
            icon = icons + "hibernate.svg";
          }
          {
            label = "logout";
            action = "swaymsg exit";
            text = "Logout";
            keybind = "e";
            icon = icons + "logout.svg";
          }
          {
            label = "shutdown";
            action = "systemctl poweroff";
            text = "Shutdown";
            keybind = "s";
            icon = icons + "shutdown.svg";
          }
          {
            label = "suspend";
            action = "systemctl suspend";
            text = "Suspend";
            keybind = "u";
            icon = icons + "suspend.svg";
          }
          {
            label = "reboot";
            action = "systemctl reboot";
            text = "Reboot";
            keybind = "r";
            icon = icons + "reboot.svg";
          }
        ];
      };
    };
  };
}
