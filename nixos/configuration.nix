# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
{
  lib,
  pkgs,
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

  networking.networkmanager = {
    enable = true; # Easiest to use and most distros use this by default.
    wifi = {
      powersave = true;
    };
  };

  services.usbmuxd = {
    enable = true;
    package = pkgs.usbmuxd2;
  };

  services.udisks2 = {
    enable = true;
  };

  # Set your time zone.
  time.timeZone = "Asia/Tokyo";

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

  programs = {
    obs-studio = {
      enable = true;
      enableVirtualCamera = true;
    };
  };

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

  users.users = {
    ${username} = {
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
    };
  };

  environment.systemPackages = [
    pkgs.aria2
    pkgs.bluetuith
    pkgs.busybox
    pkgs.docker-compose
    pkgs.gnome-keyring
    pkgs.gparted
    pkgs.htop
    pkgs.ifuse
    pkgs.inetutils
    pkgs.intel-gpu-tools
    pkgs.kdePackages.print-manager
    pkgs.libimobiledevice
    # pkgs.rnnoise-plugin
    pkgs.rpi-imager
    # pkgs.vbam
    pkgs.virt-manager
    # pkgs.wayland-protocols
    pkgs.wget
    pkgs.xdg-desktop-portal
    pkgs.xdg-desktop-portal-gnome
    pkgs.xwayland-satellite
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

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Electronアプリのためのオゾンバックエンド
    XMODIFIERS = "@im=fcitx"; # または "@im=ibus"
  };

  services.i2p.enable = true;

  services.pcscd.enable = true;

  programs.nix-ld.enable = true;

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      UseDns = true;
      PasswordAuthentication = false;
      StreamLocalBindUnlink = true;
    };
  };

  system.stateVersion = "26.11"; # Did you read the comment?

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
