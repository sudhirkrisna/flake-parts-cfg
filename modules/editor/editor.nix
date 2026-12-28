{ self, ... }:

{
  flake.homeModules.vscodium = { ... }: {
    imports = with self.homeModules; [
      vscodium-base
      vscodium-nix
      vscodium-typst
      vscodium-haskell
      vscodium-rust
      vscodium-python
    ];
  };

  flake.homeModules.vscodium-base = { pkgs, ... }: {
    programs.vscodium = {
      enable = true;

      mutableExtensionsDir = false;
      profiles.default.extensions = with pkgs.vscode-extensions; [
        vscodevim.vim
        tamasfe.even-better-toml
        mkhl.direnv
      ];

      argvSettings = {
        password-store = "basic";
      };

      profiles.default.userSettings = {
        "editor.fontFamily" = "'IosevkaTerm Nerd Font', monospace";
        "editor.fontSize" = 15;
        "editor.fontLigatures" = true;
        "editor.formatOnSave" = true;
        "git.autofetch" = true;
        "git.confirmSync" = false;
        "vim.useSystemClipboard" = true;
        "explorer.confirmDragAndDrop" = false;
        "keyboard.dispatch"= "keyCode";
      };
    };
  };

}
