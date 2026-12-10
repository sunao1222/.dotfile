# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
{
  inputs,
  config,
  lib,
  pkgs,
  spkgs,
  username,
  nixosConfigurationName,
  ...
}:

{
  imports = [
    ./modules/audio.nix
    ./modules/dbus.nix
    ./modules/dtv-nix.nix
    ./modules/dux-greeter.nix
    ./modules/flatpak.nix
    ./modules/game.nix
    ./modules/llama-cpp.nix
    ./modules/open-webui.nix
    ./modules/podman.nix
    ./modules/proxychains.nix
    ./modules/rex.nix
    ./modules/tailscale.nix
    ./modules/tftpd.nix
    ./modules/tor.nix
    ./modules/udev.nix
    ./modules/uwsm.nix
    ./modules/xremap.nix
  ];
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "${nixosConfigurationName}"; # Define your hostname.
  # Pick only one of the below networking options.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  networking.networkmanager = {
    enable = true; # Easiest to use and most distros use this by default.
    wifi = {
      # backend = "iwd";
      powersave = true;
    };
  };

  # services.connman = {
  #   enable = true;
  #   wifi = {
  #     backend = "iwd";
  #   };
  # };

  # networking.wireless.iwd = {
  #   enable = true;
  #   settings = {
  #     Network = {
  #       EnableIPv6 = true;
  #     };
  #     Scan = {
  #       DisablePeriodicScan = true;
  #     };
  #     Settings = {
  #       # AutoConnect = true;
  #     };
  #   };
  # };

  services.usbmuxd = {
    enable = true;
    package = pkgs.usbmuxd2;
  };

  services.udisks2 = {
    enable = true;
  };

  # Set your time zone.
  time.timeZone = "Asia/Tokyo";

  # programs.regreet = {
  #   enable = true;
  # };

  services.upower = {
    enable = true;
  };

  services.desktopManager.cosmic.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  i18n = {
    defaultLocale = "ja_JP.UTF-8";
    extraLocaleSettings = {
      LC_CTYPE = "ja_JP.UTF-8";
      LC_NUMERIC = "ja_JP.UTF-8";
      LC_TIME = "ja_JP.UTF-8";
      LC_COLLATE = "ja_JP.UTF-8";
      LC_MONETARY = "ja_JP.UTF-8";
      LC_MESSAGES = "en_US.UTF-8";
      LC_PAPER = "ja_JP.UTF-8";
      LC_NAME = "ja_JP.UTF-8";
      LC_ADDRESS = "ja_JP.UTF-8";
      LC_TELEPHONE = "ja_JP.UTF-8";
      LC_MEASUREMENT = "ja_JP.UTF-8";
      LC_IDENTIFICATION = "ja_JP.UTF-8";
    };
  };

  security.polkit = {
    enable = true;
  };

  # 指紋認証
  services.fprintd = {
    enable = true;
    tod = {
      enable = true;
      driver = pkgs.libfprint-2-tod1-goodix;
    };
  };

  programs = {
    obs-studio = {
      enable = true;
      enableVirtualCamera = true;
    };
  };

  # services.gns3-server = {
  #   enable = true;
  #   package = spkgs.gns3-server;
  #   ubridge.enable = true;
  #   vpcs.enable = true;
  #   dynamips = {
  #     enable = true;
  #     package = spkgs.dynamips;
  #   };
  #   settings = {
  #     serverConfig = {
  #       host = "localhost";
  #       port = 3080;
  #       # projects_path = "/home/${username}/GNS3/projects";
  #       # configs_path = "home/${username}/GNS3/configs";
  #       # images_path = "home/${username}/GNS3/images";
  #       # symbols_path = "home/${username}/GNS3/symbols";
  #       # appliances_path = "home${username}/GNS3/applications";
  #     };
  #   };
  # };

  # フォント設定
  fonts = {
    packages = [
      pkgs.noto-fonts-cjk-serif
      pkgs.noto-fonts-cjk-sans
      pkgs.twemoji-color-font
      pkgs.nerd-fonts.noto
      pkgs.hackgen-nf-font
      pkgs.jetbrains-mono
      pkgs.minecraftia
    ];
    fontDir.enable = true;
    fontconfig = {
      defaultFonts = {
        serif = [
          "Noto Serif CJK JP"
          "Twemoji Color Emoji"
        ];
        sansSerif = [
          "Noto Sans CJK JP"
          "Twemoji Clolor Emoji"
        ];
        monospace = [
          "JetBrainMono Nerd Font"
          "Twemoji Color Emoji"
        ];
        emoji = [ "Twemoji Color Emoji" ];
      };
    };
  };

  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
    #   useXkbConfig = true; # use xkb.options in tty.
  };

  services = {
    displayManager = {
      enable = true;
      # autoLogin = {
      #   enable = true;
      #   user = "Iras";
      # };
      # sessionPackages = [
      #   pkgs.niri-unstable
      # ];
      # sddm = {
      #   enable = true;
      #   wayland.enable = true;
      # };
    };
    xserver = { 
      xkb.layout = "us";
      xkb.model = "pc104";
    };
  };

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  # services.printing.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.${username} = {
    isNormalUser = true;
    shell = pkgs.zsh;
    createHome = true;
    uid = 1000;
    extraGroups = [
      "dialout"
      "docker"
      "kvm"
      "libvirtd"
      "lp"
      "networkmanager"
      "wheel"
      "audio"
      "wireshark"
    ];
    packages = [
      pkgs.remmina
      # pkgs.zoom-us
      pkgs.gns3-gui
    ];
  };

  environment.systemPackages = [
    pkgs.rpi-imager
    pkgs.aria2
    pkgs.bluetuith
    pkgs.busybox
    pkgs.docker-compose
    pkgs.gnome-keyring
    pkgs.gparted
    pkgs.htop
    pkgs.ifuse
    pkgs.intel-gpu-tools
    pkgs.kdePackages.print-manager
    pkgs.libimobiledevice
    # pkgs.rnnoise-plugin
    pkgs.virt-manager
    # pkgs.wayland-protocols
    pkgs.wget
    pkgs.xdg-desktop-portal
    pkgs.xdg-desktop-portal-gnome
    pkgs.xwayland-satellite
    # pkgs.vbam
  ];

  users.groups.wireshark = {
    gid = 500;
  };

  programs = {
    zsh.enable = true;
    git.enable = true;
    firefox.enable = true;
    wireshark = {
      enable = true;
      package = pkgs.wireshark;
    };
  };

  virtualisation = {
    docker = {
      enable = true;
      rootless = {
        enable = true;
        setSocketVariable = true;
      };
    };
    waydroid = {
      enable = true;
      package = pkgs.waydroid-nftables;
    };
  };

  networking.firewall = {
    enable = true;
  };

  xdg = {
    # terminal-exec = {
    #   enable = true;
    #   settings = {
    #     default = [
    #       "${pkgs.wezterm}/share/applications/org.wezfurlong.wezterm.desktop"
    #     ];
    #   };
    # };
    portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
    };
  };

  # printerSetting
  services = {
    printing = {
      enable = true;
      drivers = [
        pkgs.epson-escpr2
        pkgs.epson-escpr
      ];
    };
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget

  environment.sessionVariables = {
    #   # Waylandを優先
    #   MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1"; # Electronアプリのためのオゾンバックエンド
    #
    #   # IMEの設定
    # GTK_IM_MODULE = "wayland";  # または "ibus"
    # QT_IM_MODULE = "wayland";   # または "ibus"
    # xwayland用
    XMODIFIERS = "@im=fcitx"; # または "@im=ibus"
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .

  services.i2p.enable = true;

  # services.i2pd = {
  #   enable = true;
  #   settings = {
  #     loglevel = "debug";
  #   };
  # };

  services.pcscd.enable = true;

  programs.nix-ld.enable = true;

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      UseDns = true;
      PasswordAuthentication = false;
    };
  };

  system.stateVersion = "25.11"; # Did you read the comment?

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };
}
