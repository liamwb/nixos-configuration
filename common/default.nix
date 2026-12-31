{ config, pkgs, ... }:
{

  # This file controls system-wide options and packages that are common to all of my machines

  imports = [
    ./rofi-wifi-menu/rofi-wifi-menu.nix
    ./system-packages.nix
    ./steam.nix
    ./katrain
    ./zotero
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  # Enable networking
  networking.networkmanager.enable = true;

  # fonts that support chinese
  fonts.packages = with pkgs; [
    nerd-fonts.intone-mono
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
  ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Enable automatic updates
  system.autoUpgrade.enable = true;
  system.autoUpgrade.allowReboot = true;

  ######### Security #########

  # enable polkit so i can save as sudo in hyprland
  security.polkit.enable = true;

  # gnome-keyring services
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.hyprland.enableGnomeKeyring = true;
  programs.seahorse.enable = true;

  # enable hyprlock to perform authentication
  security.pam.services.hyprlock = { };

  # This firefox package is used by zotero?
  nixpkgs.config.permittedInsecurePackages = [
    "firefox-esr-140-bin-unwrapped-140.17.0esr"
  ];

  ######### End Security ########

  # Input manager
  i18n.inputMethod = {
    type = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-chinese-addons ];
  };

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;
  };

  # Enable bluetooth
  hardware.bluetooth.enable = true; # enables support for Bluetooth
  hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot
  services.blueman.enable = true; # provides blueman-applet and blueman-manager

  # configure fish
  programs.fish = {
    enable = true;
  };

  # List services that you want to enable:
  services.tailscale.enable = true;

  # printing
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };
  # auto detect via network
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  # auto detect via usb
  services.ipp-usb.enable = true;

  nix.optimise.automatic = true;
  nix.gc = {
    automatic = true;
    dates = "daily";
    options = "--delete-older-than 5d";
  };

  # automount/unmount drives
  services.devmon.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  stylix.targets.kmscon.enable = false; # this was bugged & I don't use it

}
