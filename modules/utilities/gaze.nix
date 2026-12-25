{ inputs, ... }: {
  flake.nixosModules.gaze = { ... }: {
    imports = [ inputs.gaze.nixosModules.default ];
    services.gaze = {
      enable = true;
      gui.enable = true;
    };

    nix.settings = {
      substituters = [ "https://packages.gundulabs.com/nix" ];
      trusted-public-keys = [ "packages.gundulabs.com-1:uY5WonaqWCfZZgW0ICD5iCOKYykuy/8uwKko9g2z0AQ=" ];
    };
  };
}
