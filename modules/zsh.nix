{ ... }:

{
  flake.homeModules.zsh = {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      shellAliases = {
        nrs = "nh os switch ~/Configuration";
        ns = "nix-shell --run zsh -p";
      };
    };
  };
}
