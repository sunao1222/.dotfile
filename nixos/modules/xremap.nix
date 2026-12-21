{ inputs, uname, ... }:
{
  imports = [
    inputs.xremap.nixosModules.default
  ];

  services.xremap = {
    enable = true;
    userName = "${uname}";
    serviceMode = "system";
    withNiri = true;
    config = {
      modmap = [
        {
          name = "Change CapsLock Ctrl_L";
          remap = {
            Ctrl_L = "CapsLock";
            CapsLock = "Ctrl_L";
          };
        }
      ];
    };
  };
}
