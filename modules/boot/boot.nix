{ ... }: {
  flake.nixosModules.boot =
    { pkgs, ... }:
    let
      oled-swan = pkgs.runCommand "plymouth-theme-oled-swan" { } ''
        dir=$out/share/plymouth/themes/oled-swan
        mkdir -p $dir
        cp ${./oled-swan}/*.{png,script,plymouth} $dir/
        substituteInPlace $dir/oled-swan.plymouth \
          --replace-fail /usr/share/plymouth/themes/oled-swan $dir
      '';
    in
    {
      boot = {
        loader.timeout = 0;
        plymouth = {
          enable = true;
          theme = "oled-swan";
          themePackages = [ oled-swan ];
        };
        consoleLogLevel = 3;
        kernelParams = [
          "quiet"
          "rd.udev.log_level=3"
          "rd.systemd.show_status=auto"
        ];
      };
    };
}
