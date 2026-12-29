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
      vscodium-nautilus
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
        "keyboard.dispatch" = "keyCode";
      };
    };
  };

  flake.homeModules.vscodium-nautilus =
    { lib, pkgs, ... }:

    let
      codium = lib.getExe pkgs.vscodium;

      extension = pkgs.writeText "open-in-vscodium.py" ''
        import subprocess

        from gi.repository import GObject, Nautilus


        class OpenInVSCodium(GObject.GObject, Nautilus.MenuProvider):
            def _menu_item(self, name, folder):
                path = folder.get_location().get_path()
                # path is None for locations with no local path (e.g. Trash)
                if not path:
                    return []

                item = Nautilus.MenuItem(
                    name=f"OpenInVSCodium::{name}",
                    label="Open in VSCodium",
                )
                item.connect("activate", self._open, path)
                return [item]

            def _open(self, _item, path):
                subprocess.Popen(["${codium}", path], start_new_session=True)

            def get_background_items(self, *args):
                return self._menu_item("Background", args[-1])

            def get_file_items(self, *args):
                files = args[-1]
                if len(files) != 1 or not files[0].is_directory():
                    return []
                return self._menu_item("Folder", files[0])
      '';
    in
    {
      xdg.dataFile."nautilus-python/extensions/open-in-vscodium.py".source = extension;
    };

}
