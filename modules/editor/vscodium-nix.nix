{ ... }: {
  flake.homeModules.vscodium-nix = { pkgs, ... }: {
    programs.vscodium = {
      profiles.default.extensions = with pkgs.vscode-extensions; [
        jnoortheen.nix-ide
      ];

      profiles.default.userSettings = {
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "nix.serverSettings.nixd.options.home-manager.expr" =
          "(builtins.getFlake (builtins.toString ./.)).nixosConfigurations.nixos.options.home-manager.users.type.getSubOptions []";
      };
    };

    home.packages = with pkgs; [
      nixd
      nixfmt
    ];
  };
}
