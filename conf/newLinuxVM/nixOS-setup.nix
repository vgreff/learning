{ config, pkgs, ... }:

{
  imports = [ 
    ./hardware-configuration.nix 
  ];

  # Bootloader setup (Assumes modern UEFI; adjust to GRUB if using Legacy BIOS)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking settings
  networking.hostName = "nixos-dev-vm";
  networking.networkmanager.enable = true;

  # Time zone & Language localization
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  # 1. Enable XFCE Desktop Environment
  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
    displayManager.lightdm.enable = true;
  };
  
  # Enable xfconf tracking required for programmatic XFCE environment edits
  programs.xfconf.enable = true;

  # 2. Automated Script to enforce 16 Workspaces in a 4x4 Grid layout
  systemd.user.services.xfce-workspace-grid = {
    description = "Configure XFCE 16 Workspaces in 4 Rows";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    script = ''
      # Small pause ensures the xfconf daemon is fully active before running queries
      sleep 3
      ${pkgs.xfce.xfconf}/bin/xfconf-query -c xfwm4 -p /general/workspace_count -s 16 --create --type int
      ${pkgs.xfce.xfconf}/bin/xfconf-query -c xfwm4 -p /general/workspace_rows -s 4 --create --type int
    '';
  };

  # 3. System Services (Replacing RHEL manual service triggers)
  services.openssh.enable = true;            # Replaces systemctl start sshd
  virtualisation.docker.enable = true;       # Replaces manual docker-ce installation steps
  virtualisation.vmware.guest.enable = true; # Replaces open-vm-tools-desktop

  # MariaDB Server Setup (Replacing MariaDB-server / repo setup)
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };

  # 4. Comprehensive Package Mappings
  environment.systemPackages = with pkgs; [
    # Core RHEL Script Utilities
    nettools
    wget
    gnupg
    vim
    emacs
    rename
    socat
    jq
    jc
    tree
    htop
    ncdu
    pv
    tcpreplay
    cloud-utils # Contains growpart
    sqlite

    # Version Control & Terminals
    gitFull # Includes gitk natively
    gh      # GitHub CLI
    tabby   # Tabby terminal application
    zsh

    # Compilers, Toolchains, and Build Systems
    gnumake
    cmakeCurses # Replaces cmake-qt-gui/cmake3
    ninja
    autoconf
    automake
    autoconf-archive
    doxygen
    texinfo
    help2man
    binutils
    libatomic_ops
    expat
    gmp

    # GCC Toolsets (NixOS structures separate compiler iterations standalone)
    gcc11
    gcc12
    gcc13

    # LLVM Compiler Stack
    llvmPackages.clang
    llvmPackages.lldb
    llvmPackages.clang-tools # Includes extra utilities

    # Diagnostics & Troubleshooting
    gdb
    ddd
    meld
    wireshark

    # Cloud Providers & Interpreters
    awscli2
    python3
    python3Packages.pip
    python3Packages.ipython
    conan

    # Perl scripting support requested by script dependencies
    perlPackages.IPCCmd
  ];

  # System permissions configuration cleanly required for Wireshark packet capture
  programs.wireshark.enable = true;

  # Allow proprietary tools like Tabby Terminal to resolve cleanly
  nixpkgs.config.allowUnfree = true;

  # Configure your standard system user interaction loop
  users.users.developer = {
    isNormalUser = true;
    description = "Development Account";
    extraGroups = [ "wheel" "docker" "wireshark" "networkmanager" ]; 
    home = "/home/developer";
  };

  # Tracking variable for initial configuration stability state
  system.stateVersion = "24.11"; 
}
