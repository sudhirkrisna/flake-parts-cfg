{ ... }: {
  flake.homeModules.vscodium-rust = { pkgs, ... }: {
    programs.vscodium = {
      profiles.default.extensions = with pkgs.vscode-extensions; [
        rust-lang.rust-analyzer
        vadimcn.vscode-lldb
      ];

      profiles.default.userSettings = {
        "rust-analyzer.server.path" = "rust-analyzer";
      };
    };
  };
}
