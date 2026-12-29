{ ... }: {
  flake.nixosModules.gnome = { pkgs, ... }: {

    services.displayManager = {
      gdm.enable = true;
      defaultSession = "gnome";
      autoLogin = {
        enable = true;
        user = "sudhirk";
      };
    };

    environment.systemPackages = with pkgs; [
      gnomeExtensions.blur-my-shell
      gnomeExtensions.just-perfection
      gnomeExtensions.hide-top-bar
      nautilus-python
      (pkgs.runCommand "gnome-shell-extension-swan-ripple" { } ''
        dir=$out/share/gnome-shell/extensions/swan-ripple@local
        mkdir -p $dir
        cp ${./swan-ripple}/* $dir/
      '')
    ];

    services.desktopManager.gnome.enable = true;
  };
}
