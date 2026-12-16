{
  imports = [
    ./hyprlock.nix
    ./cursor.nix
  ];
  home.file.".config/hypr/hypridle.conf".source = ./hypridle.conf;

  # lua config for hyprland is ugly as sin with home manager, so just write lua

  # Monitor config must be set per-host in hosts/__/home.nix
  home.file.".config/hypr" = {
    source = ./lua;
    recursive = true;
  };

  # programs.hyprlock.enable is set in ./hyprlock.nix
  # Note that PAM must be configured to enable hyprlock to perform authentication. The package installed through home-manager will not be able to unlock the session without this configuration.
  #
  # On NixOS, it can be enabled using:
  #
  # security.pam.services.hyprlock = {};
}
