# Generated via dconf2nix: https://github.com/gvolpe/dconf2nix
{ ... }:

{
  flake.homeModules.gnome =

    {
      dconf.enable = true;

      dconf.settings = {
        "org/gnome/desktop/input-sources" = {
          xkb-options = [ "caps:escape" ];
        };

        "org/gnome/desktop/background" = {
          color-shading-type = "solid";
          picture-options = "zoom";
          picture-uri = "file://${./wallpaper.jpg}";
          picture-uri-dark = "file://${./wallpaper.jpg}";
          primary-color = "#000000000000";
          secondary-color = "#000000000000";
        };

        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          enable-animations = true;
        };

        "org/gnome/desktop/peripherals/touchpad" = {
          two-finger-scrolling-enabled = true;
        };

        "org/gnome/desktop/screensaver" = {
          lock-enabled = false;
        };

        "org/gnome/desktop/wm/keybindings" = {
          close = [ "<Super>q" ];
        };

        "org/gnome/settings-daemon/plugins/color" = {
          night-light-schedule-automatic = false;
        };

        "org/gnome/settings-daemon/plugins/media-keys" = {
          custom-keybindings = [
            "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
            "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1/"
            "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2/"
            "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3/"
            "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4/"
            "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom5/"
          ];
        };

        "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
          binding = "<Super>e";
          command = "nautilus -w";
          name = "File Explorer";
        };

        "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom1" = {
          binding = "<Shift><Super>q";
          command = "poweroff";
          name = "Poweroff";
        };

        "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom2" = {
          binding = "<Shift><Super>r";
          command = "reboot";
          name = "Reboot";
        };

        "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom3" = {
          binding = "<Super>z";
          command = "zen-twilight";
          name = "Browser";
        };

        "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom4" = {
          binding = "<Super>t";
          command = "ghostty";
          name = "Terminal";
        };

        "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom5" = {
          binding = "<Super>d";
          command = "discord";
          name = "Discord";
        };

        "org/gnome/shell" = {
          enabled-extensions = [
            "blur-my-shell@aunetx"
            "just-perfection-desktop@just-perfection"
            "swan-ripple@local"
            "hidetopbar@mathieu.bidon.ca"
          ];
        };

        "org/gnome/shell/extensions/blur-my-shell" = {
          settings-version = 10;
        };

        "org/gnome/shell/extensions/blur-my-shell/applications" = {
          blur = false;
          pipeline = "pipeline_default";
          pipeline-dark = "pipeline_default";
          pipeline-light = "pipeline_default_light";
          static-blur = true;
        };

        "org/gnome/shell/extensions/blur-my-shell/panel" = {
          blur = false;
        };

        "org/gnome/shell/extensions/blur-my-shell/popup" = {
          screenshot-corner-radius = 36;
        };

        "org/gnome/shell/extensions/just-perfection" = {
          accent-color-icon = false;
          accessibility-menu = true;
          activities-button = true;
          animation = 6;
          clock-menu = true;
          dash = false;
          dash-icon-size = 0;
          invert-calendar-column-items = false;
          keyboard-layout = true;
          panel = true;
          panel-in-overview = true;
          quick-settings-dark-mode = true;
          ripple-box = true;
          search = false;
          show-apps-button = true;
          startup-status = 0;
          support-notifier-type = 0;
          theme = true;
          top-panel-position = 0;
          window-demands-attention-focus = false;
          window-picker-icon = true;
          workspace = true;
          workspaces-in-app-grid = true;
        };

        "org/gnome/settings-daemon/plugins/power" = {
          power-button-action = "nothing";
        };

        "org/gtk/gtk4/settings/file-chooser" = {
          show-hidden = true;
        };
      };
    };
}
