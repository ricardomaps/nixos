{
  pkgs,
  lib,
  config,
  ...
}:
{
  wayland.windowManager.sway = {
    enable = true;
    package = null;
    checkConfig = false;
    wrapperFeatures.gtk = true;
    config = {
      modifier = "Mod4";
      terminal = "ghostty";
      bars = [];
      defaultWorkspace = "workspace number 5";
      menu = "";
      gaps = {
        inner = 5;
        outer = 5;
        smartBorders = "on";
      };
      input."*" = {
        tap = "enabled";
        click_method = "clickfinger";
        natural_scroll = "enabled";
        dwt = "enabled";
      };
      seat."*" = {
        hide_cursor = "2000";
      };
      startup = [
        { command = "noctalia"; }
      ];
      keybindings = lib.mkOptionDefault {
        "${config.wayland.windowManager.sway.config.modifier}+Shift+c" = "kill";
        "${config.wayland.windowManager.sway.config.modifier}+space" = "exec noctalia msg panel-toggle launcher";
        "--locked XF86AudioRaiseVolume" = "exec noctalia msg volume-up";
        "--locked XF86AudioLowerVolume" = "exec noctalia msg volume-down";
        "--locked XF86AudioMute" = "exec noctalia msg volume-mute";
        "--locked XF86MonBrightnessUp" = "exec noctalia msg brightness-up";
        "--locked XF86MonBrightnessDown" = "exec noctalia msg brightness-down";
      };
      window.titlebar = false;
      workspaceAutoBackAndForth = true;
    };
    extraConfig = ''
      animation_duration_ms 250
      corner_radius 12
      shadows enable
      blur enable
      blur_xray disable
    '';
  };
  
  xdg.portal = {
    config.sway = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.ScreenCast" = "wlr";
      "org.freedesktop.impl.portal.Screenshot" = "wlr";
      "org.freedesktop.impl.portal.Inhibit" = "none";
    };
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
    ];
  };
}
