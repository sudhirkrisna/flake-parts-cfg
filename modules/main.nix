{ inputs, self, ... }:

{
  imports = [ inputs.home-manager.flakeModules.home-manager ];

  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      home-manager
      config-base
      hardware
      terminal
      moonshine
      gnome
      gaze
      nh
      discord
      fonts
      boot
    ];
  };

  flake.nixosModules.home-manager = { ... }: {

    imports = [ inputs.home-manager.nixosModules.home-manager ];

    home-manager.useGlobalPkgs = true;
    home-manager.useUserPackages = true;
    home-manager.backupFileExtension = "backup";

    home-manager.users.sudhirk = {
      imports = with self.homeModules; [
        git
        zen
        direnv
        vscodium
        gnome
        zsh
        starship
      ];

      home.stateVersion = "26.11";
    };
  };
}
