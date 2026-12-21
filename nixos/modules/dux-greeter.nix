{ inputs, uname, config, ... }:
{
  imports =[ inputs.dux-greeter.nixosModules.default ];

  programs.dms-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = "/home/${uname}";
    configFiles = [
      "/home/${uname}/.config/dms/settings.json"
    ];
  };

  security.pam.services.greetd = {
    fprintAuth = config.services.fprintd.enablePam;
    u2fAuth = true;
  };
}
