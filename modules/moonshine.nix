{ ... }:

{
  flake.nixosModules.moonshine = { ... }: {
    services.moonshine.enable = true;
    services.moonshine.user = "sudhirk";
  };
}
