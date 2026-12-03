{
  imports = [
    # ./hyprland.nix
    ./hyprlock.nix
    ./cursor.nix
  ];
  home.file.".config/hypr/hypridle.conf".source = ./hypridle.conf;

  # lua config for hyprland is ugly as sin with home manager, so just write lua

  home.file.".config/hypr/hyprland.lua".source = ./lua/hyprland.lua;

  home.file.".config/hypr/autostart.lua".source = ./lua/autostart.lua;
  home.file.".config/hypr/appearance.lua".source = ./lua/appearance.lua;
  home.file.".config/hypr/keybinds.lua".source = ./lua/keybinds.lua;
  home.file.".config/hypr/env.lua".source = ./lua/env.lua;
  home.file.".config/hypr/input.lua".source = ./lua/input.lua;
  # Monitor config must be set per-host in hosts/__/home.nix
  home.file.".config/hypr/windowrules.lua".source = ./lua/windowrules.lua;
  home.file.".config/hypr/workspacerules.lua".source = ./lua/workspacerules.lua;
  home.file.".config/hypr/xwayland.lua".source = ./lua/xwayland.lua;

  programs.hyprlock.enable = true;
  # Note that PAM must be configured to enable hyprlock to perform authentication. The package installed through home-manager will not be able to unlock the session without this configuration.
  #
  # On NixOS, it can be enabled using:
  #
  # security.pam.services.hyprlock = {};
}
