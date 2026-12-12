{
  inputs,
  lib,
  config,
  username,
  pkgs,
  spkgs,
  ...
}:
{
  imports = [
    ./modules/agent-skills/agent-skills.nix
    ./modules/btop/btop.nix
    ./modules/cursor/cursor.nix
    ./modules/devOps/devOps.nix
    ./modules/discord/discord.nix
    ./modules/ghostty/ghostty.nix
    ./modules/git/git.nix
    ./modules/gpg/gpg.nix
    ./modules/im/im.nix
    ./modules/mcp-server/mcp-server.nix
    ./modules/ncspot/ncspot.nix
    ./modules/neovim/neovim.nix
    ./modules/obsidian/obsidian.nix
    ./modules/omp/omp.nix
    # ./modules/openchamber/openchamber.nix
    # ./modules/opencode/opencode.nix
    ./modules/pi/pi.nix
    ./modules/prismlauncher/prismlauncher.nix
    # ./modules/rpi-imager/rpi-imager.nix
    # ./modules/solidcraft/solidcraft.nix
    ./modules/ssh/ssh.nix
    ./modules/taskwarrior/taskwarrior.nix
    ./modules/tiny/tiny.nix
    ./modules/trayscale/trayscale.nix
    ./modules/web-browser/web-browser.nix
    ./modules/wezterm/wezterm.nix
    ./modules/wine/wine.nix
    ./modules/wm/wm.nix
    ./modules/yazi/yazi.nix
    ./modules/zsh/zsh.nix
  ];


  home = rec {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.11";
  };
  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    inputs.solidcraft.packages.${pkgs.stdenv.hostPlatform.system}.default
    # inputs.mermark-editor.packages.${pkgs.stdenv.hostPlatform.system}.default
    blender
    brightnessctl
    calcurse
    drawio
    element-desktop
    feishin
    freecad-wayland
    glide-media-player
    grimblast
    image-roll
    impala
    kicad
    mpv
    nmgui
    notion-electron
    orca-slicer
    parsec-bin
    pavucontrol
    picocom
    ranger
    remmina
    # rpi-imager
    screen
    slack
    spotify
    termusic
    waydroid-helper
    winboat
    zathura
  ];

  home.sessionVariables = {
    TERMINAL = "${pkgs.wezterm}/bin/wezterm";
    BROWSER = "${pkgs.firefox}/bin/firefox";
  };

  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
    };
    mimeApps = {
      enable = true;
      defaultApplications = {
        "text/html" = "firefox.desktop";
        "x-scheme-handler/http" = "firefox.desktop";
        "x-scheme-handler/https" = "firefox.desktop";
      };
    };
  };

  programs = {
    cava = {
      enable = true;
    };
  };

  services.mpris-proxy = {
    enable = true;
  };

  services.udiskie = {
    enable = true;
    automount = false;
    settings = {
      program_options = {
        file_manager = "${pkgs.yazi}/bin/yazi";
      };
    };
  };

  home.file = {
    ".config/ranger/rc.conf".text = ''
      set preview_images true
      set preview_images_method iterm2
    '';
  };
}
