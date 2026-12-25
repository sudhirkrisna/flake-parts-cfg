{ ... }: {
  flake.homeModules.vscodium-haskell = { pkgs, ... }: {
    programs.vscodium = {
      profiles.default.extensions = with pkgs.vscode-extensions; [
        haskell.haskell
        justusadam.language-haskell
      ];

      profiles.default.userSettings = {
        "haskell.manageHLS" = "PATH";
      };
    };
  };
}
