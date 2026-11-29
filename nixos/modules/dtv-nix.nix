{ inputs, ... }:

{
  imports = [
    inputs.dtv-nix.nixosModules.default
  ];

  services.edcb = {
    enable = true;
  };

  services.konomitv = {
    enable = true;
  };
}
