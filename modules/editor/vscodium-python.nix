{ ... }: {
  flake.homeModules.vscodium-python = { pkgs, ... }: {
    programs.vscodium = {
      profiles.default.extensions = with pkgs.vscode-extensions; [
        ms-python.python
        charliermarsh.ruff
        detachhead.basedpyright
      ];

      profiles.default.userSettings = {
        "basedpyright.importStrategy" = "fromEnvironment";
        "ruff.importStrategy" = "fromEnvironment";
        "basedpyright.path" = [ "basedpyright" ];
        "basedpyright.disableOrganizeImports" = true;

        "[python]" = {
          "editor.defaultFormatter" = "charliermarsh.ruff";
          "editor.codeActionsOnSave" = {
            "source.fixAll" = "explicit";
            "source.organizeImports" = "explicit";
          };
        };
      };
    };
  };
}
