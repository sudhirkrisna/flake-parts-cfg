{ ... }: {
  flake.homeModules.vscodium-typst = { pkgs, ... }: {
    home.packages = [
      pkgs.tinymist
      pkgs.typst
    ];

    programs.vscodium.profiles.default = {
      extensions = [ pkgs.vscode-extensions.myriad-dreamin.tinymist ];
      userSettings = {
        "tinymist.serverPath" = "${pkgs.tinymist}/bin/tinymist";
      };
    };
  };
}
