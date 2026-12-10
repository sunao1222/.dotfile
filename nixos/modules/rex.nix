{ inputs, username, ... }:

{
  imports = [
    inputs.rex.nixosModules.default
  ];

  services.rex = {
    enable = true;
    # tailscaleServe.enable = true;
  };

  users.users.${username} = {
    extraGroups = [ "rex" ];
  };
}
