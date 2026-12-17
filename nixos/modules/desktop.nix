{ config, pkgs, inputs, ... }:

{
  ############################################################
  # X11 configuration and input
  ############################################################

  services.xserver = {
    enable = true;
    videoDrivers = [ "amdgpu" ];

    xkb = {
      layout = "us,rs,rs";
      variant = ",latin,";
      options = "grp:alt_shift_toggle,caps:escape,ctrl:swap_lalt_lctl,altwin:swap_ralt_rwin";
    };

    autoRepeatInterval = 25; # Interval between repeats (ms)
    autoRepeatDelay = 200; # Delay before repeat (ms)
  };

  services.libinput = {
    # Enable touchpad support (enabled default in most desktopManager).
    enable = true;
    mouse = {
      accelProfile = "flat";
      accelSpeed = "0.0";
    };
  };

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  ############################################################
  # Display manager
  ############################################################

  services.displayManager = {
    # ly.enable = true;
    # ly.x11Support = false;
    dux-greeter = {
      enable = true;
      compositor.name = "niri";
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
  # programs.hyprland.enable = true;

  # Enable the Niri Window Manager
  programs.niri.enable = true;
  programs.niri.useNautilus = false;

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
    # Apps fix to use wayland
    QT_QPA_PLATFORM = "wayland;xcb"; # Qt apps
    GDK_BACKEND = "wayland,x11"; # GTK apps
    ELECTRON_OZONE_PLATFORM_HINT = "wayland"; # Electron
    MOZ_ENABLE_WAYLAND = "1"; # Firefox
    NIXOS_OZONE_WL = "1"; # Electron

    # Java GUI fix
    _JAVA_AWT_WM_NONREPARENTING = "1";

    # Qt and KDE apps styling and fix
    # QT_QPA_PLATFORMTHEME = "qt6ct";
    # XDG_MENU_PREFIX = "plasma-";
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
  # Other services
  ############################################################

  # Enable flatpak
  services.flatpak.enable = true;

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Keyring
  # services.gnome.gnome-keyring.enable = true;
  # programs.seahorse.enable = true;
}
