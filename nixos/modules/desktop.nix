{ config, pkgs, inputs, ... }:

{
  ############################################################
  # Display manager
  ############################################################

  services.displayManager = {
    # ly.enable = true;
    # ly.x11Support = false;
    dux-greeter = {
      enable = true;
      compositor.name = "hyprland";
      configHome = "/home/pavlem";
    };
  };

  ############################################################
  # Desktop environments and WMs
  ############################################################

  # Enable the GNOME Desktop Environment
  # services.desktopManager.gnome.enable = true;

  # Enable the Pantheon Desktop Environment
  # services.desktopManager.pantheon.enable = true;
  
  # Enable the Sway Window Manager
  # programs.sway.enable = true;

  # Enable the Hyprland Window Manager
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Enable the Niri Window Manager
  # programs.niri.enable = true;
  # programs.niri.useNautilus = false; # to use other file picker

  ############################################################
  # Portals (file pickers, screen sharing, etc.)
  ############################################################

  xdg.portal = {
    enable = true;
    # wlr.enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      # xdg-desktop-portal-gnome
    ];
    config.common.default = [ "gtk" ];
  };

  ############################################################
  # Session Variables
  ############################################################

  environment.sessionVariables = {
    TERMINAL = "wezterm";
    EDITOR = "nvim";
    VISUAL = "nvim";
    BROWSER = "brave-origin";

    # Enforce wayland for qt, gdk, electron
    QT_QPA_PLATFORM = "wayland;xcb";
    GDK_BACKEND = "wayland,x11";
    NIXOS_OZONE_WL = "1";
  };

  ############################################################
  # Virtualization
  ############################################################

  programs.virt-manager.enable = true;
  virtualisation = {
    docker.enable = true;

    libvirtd.enable = true;
    spiceUSBRedirection.enable = true;
  };

  ############################################################
  # SSH
  ############################################################

  # services.openssh.enable = true;
  # services.openssh.settings.PasswordAuthentication = true;
  # services.tailscale.enable = true;

  ############################################################
  # Services for WMs
  ############################################################

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  # Power Managment
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Keyring
  services.gnome.gnome-keyring.enable = true;

  ############################################################
  # Other services
  ############################################################

  # Enable flatpak
  services.flatpak.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;
}
