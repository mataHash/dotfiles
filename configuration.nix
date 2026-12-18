{
  pkgs,
  config,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
  ];

  nix.settings.experimental-features = ["nix-command" "flakes"];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxKernel.packages.linux_7_3;
  networking.hostName = "nixos";

  networking.networkmanager.enable = true;

  time.timeZone = "America/Santo_Domingo";

  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };
  nixpkgs.config.allowUnfree = true;
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
    powerManagement.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  users.users.mata = {
    isNormalUser = true;
    extraGroups = ["networkmanager" "wheel" "kvm" "input" "docker"];
  };

  virtualisation.docker.enable = true;

  programs.firefox.enable = true;
  hardware.graphics.enable = true;
  programs.uwsm.enable = true;
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };
  programs.starship.enable = true;

  services.libinput.enable = true;
  services.displayManager.ly = {
    enable = true;
  };
  services.power-profiles-daemon.enable = true;
  environment.sessionVariables = {
    XDG_PICTURES_DIR = "$HOME/Pictures";
    QT_QPA_PLATFORM = "wayland;xcb";
    GDK_BACKEND = "wayland,x11";
    GRIM_DEFAULT_DIR = "$HOME/Pictures";
    _JAVA_AWT_OBNX_WM_NONREPARENTING = "1";
  };
  environment.systemPackages = with pkgs; [
    clamav
    perf
    tree
    man-pages
    act
    bc
    wget
    neovim
    curl
    gawk
    jq
    html-tidy
    ffmpeg
    vlc
    hyprpaper
    proton-vpn
    obs-studio
    kdePackages.kdenlive
    imv
    librsvg
    inkscape
    zathura
    poppler-utils
    texliveSmall
    git
    w3m
    ddgr
    kitty
    hyprpicker
    brightnessctl
    brave
    tmux
    wl-clipboard
    cliphist
    github-cli
    ripgrep
    fd
    keepassxc
    godot
    tree-sitter
    gcc
    clang-tools
    clang
    gdb
    nil
    alejandra
    lua-language-server
    stylua
    gnumake
    unzip
    grim
    slurp
    fastfetch
    kubectl
    kind
    qemu
    base16-schemes
    pandoc
    fuzzel
    waybar
    localsend
    syncthing
    thunderbird
    rustdesk-flutter
    swaynotificationcenter
    swayosd
    mermerd
    mermaid-cli
    hypridle
    hyprlock
    yamllint
    yq
  ];

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false;
  };

  services.openssh.enable = false;
  services.clamav.daemon.enable = true;
  services.clamav.updater.enable = true;

  system.stateVersion = "26.05";
}
