{
  pkgs,
  ...
}:

{
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      systemd-boot = {
        enable = true;
        editor = false;
      };
      efi.canTouchEfiVariables = true;
    };
  };

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
    };
  };

  networking = {
    hostName = "mefi";
    useDHCP = false;
    dhcpcd.enable = false;
    wireless.iwd = {
      enable = true;
      settings = {
        General = {
          EnableNetworkConfiguration = true;
          AddressRandomization = "network";
          AddressRandomizationRange = "full";
        };
      };
    };
    nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];
  };

  time.timeZone = "Etc/GMT-7";

  hardware = {
    graphics.enable = true;
    enableRedistributableFirmware = true;
    bluetooth.enable = true;
  };
  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
      defaultNetwork.settings.dns_enabled = true;
    };
  };

  services = {
    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
    };
    fstrim.enable = true;
    resolved.enable = true;
  };

  users.users = {
    loma = {
      isNormalUser = true;
      shell = pkgs.zsh;
      extraGroups = [
        "wheel"
      ];
      initialPassword = "dildo";
    };
    root = {
      shell = pkgs.zsh;
      initialPassword = "dildo";
    };
  };

  programs = {
    sway = {
      enable = true;
      xwayland.enable = false;
    };
    zsh.enable = true;
    nh = {
      enable = true;
    };
    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
      pinentryPackage = pkgs.pinentry-tty;
    };
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
    priority = 100;
  };

  documentation.enable = false;

  fonts.packages = with pkgs; [
    iosevka-bin
  ];

  environment.systemPackages = with pkgs; [
    vim
    neovim
    git
    gnumake
    fasm
    llvm
    clang
    clang-tools
    i3status-rust
    wget
    wlsunset
    grim
    brightnessctl
    slurp
    foot
    tmux
    lldb
    translate-shell
    bluez
    (pass.withExtensions (exts: [ exts.pass-otp ]))
    ncdu
    rsync
    htop
    bc
    mpv
    swayimg
    swaybg
    lld
    wmenu
    less
    openssh
    wl-clipboard
    cmake
    nmap
    hyperfine
    rustup
    swayidle
    swaylock
    pavucontrol
    valgrind
    fzf
    traceroute
    xxd
    ripgrep
    nasm
    yazi
    tcpdump
    stow
    ninja
    unzip
    bluetui
    tokei
    usbutils
    netcat
    lsof
    cliphist
    iw
    hyprpicker
    ffmpeg
    wf-recorder
    git-lfs
    wlvncc
    woomer
    libnotify
    fnott
    nixfmt
    firefox
    d2
  ];

  system.stateVersion = "26.11";
}
