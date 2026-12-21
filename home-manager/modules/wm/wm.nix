{
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./dms/dms.nix
    ./niri/niri.nix
    # ./serpantinum/serpantinum.nix
    # ./walker/walker.nix
  ];

  # programs.waybar = {
  #   enable = true;
  #   systemd = {
  #     enable = true;
  #   };
  #   settings = import ./waybar.nix;
  #   style = builtins.readFile ./waybar.css;
  # };

  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    Unit = {
      Description = "polkit-gnome-authentication-agent-1";
      Wants = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
    Service = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };

  home.packages = [
    # https://wiki.nixos.org/wiki/Secret_Service
    # pkgs.gcr_4
    # pkgs.polkit_gnome
    pkgs.wl-clipboard-rs
    pkgs.wl-mirror
  ];

  gtk = {
    enable = true;
    theme = {
      name = "Tokyonight-Dark";
      package = pkgs.tokyonight-gtk-theme;
    };
    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
  };

  services = {
    awww = {
      enable = true;
      package = inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.awww;
    };
  };
}
