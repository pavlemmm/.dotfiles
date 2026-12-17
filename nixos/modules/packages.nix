{ config, pkgs, inputs, ... }:

{
  ############################################################
  # System-level programs
  ############################################################

  environment.systemPackages = with pkgs; [
    ############################
    # IDEs and Tools
    ############################
    # Terminals
    wezterm
    # ghostty
    # alacritty

    # IDEs
    neovim
    # tmux
    # zed-editor
    vscode

    # Dev Tools
    chatgpt
    codex

    ############################
    # Development
    ############################
    # LSPs
    lua-language-server
    # typescript-language-server
    # pyright
    # clang-tools
    # nil
    # tailwindcss-language-server
    # emmet-ls

    # Compilers/Interpreters
    gcc
    gnumake
    nodejs
    python3

    ############################
    # Web Browsers
    ############################
    # chromium
    # librewolf
    brave-origin

    ############################
    # Desktop applications
    ############################
    # gimp
    # krita
    pinta
    obsidian
    # gparted
    # onlyoffice-desktopeditors
    euro-office-desktopeditors
    discord
    transmission_4-gtk
    vlc
    viber

    ############################
    # CLI utilities
    ############################
    git
    gh # github cli
    ripgrep
    unzip
    yazi
    zoxide
    oh-my-posh
    fzf
    eza
    fastfetch
    bat # better cat cmd
    efibootmgr # efi boot tool
    unar # unzip rar, zip, gzip, tar, 7z
    exfatprogs # mkfs.exfat tool
    wl-clipboard # wayland clipboard

    ############################
    # Window manager utilities
    ############################
    # Dux
    dux-shell
    dux-gop # dux top
    power-profiles-daemon # battery display for dux
    quickshell
    adw-gtk3 # for gtk
    adwaita-icon-theme # for icons, cursor
    matugen # for theming



    ############################
    # Desktop environment utilities
    ############################
    dconf-editor

    # Gnome
    # gnome-tweaks

    # KDE
    # qalculate-qt # qt calculator
    # libsForQt5.qt5ct # styling for qt5
    # qt6Packages.qt6ct # styling for qt6
    # mission-center # system monitor replacement for WMs
  ];

  ############################
  # Programs
  ############################

  programs.dux-files.enable = true;
  programs.dux-search.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
  };

  programs.zsh.enable = true;

  ############################
  # Fonts
  ############################

  fonts = {
    fontconfig.defaultFonts = {
        serif = [ "Noto Serif" ];
        sansSerif = [ "Noto Sans" ];
        monospace = [ "JetBrainsMono Nerd Font" ];
      };

    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
    ];
  };
}
