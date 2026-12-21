{ inputs, uname, ... }:

{
  imports = [
    inputs.rex.nixosModules.default
  ];

  services.rex = {
    enable = true;
    # tailscaleServe.enable = true;
  };

  users.users.${uname} = {
    extraGroups = [ "rex" ];
  };
}
