{ ... }: {
  flake.nixosModules.terminal = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.ghostty ];

    xdg.terminal-exec = {
      enable = true;
      settings = {
        default = [ "com.mitchellh.ghostty.desktop" ];
      };
    };

    programs.nautilus-open-any-terminal = {
      enable = true;
      terminal = "ghostty";
    };
  };
}
