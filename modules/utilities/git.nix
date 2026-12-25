{ ... }:

{
  flake.homeModules.git = { ... }: {

    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "Sudhir Krisna";
          email = "sudhboiii@gmail.com";
        };
        init.defaultBranch = "main";
      };
    };

  };
}
