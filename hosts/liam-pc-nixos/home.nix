{ pkgs, pc-background, ... }:

{
  imports = [
    ./../../home/default.nix
  ];

  home.packages = with pkgs; [
    chromium
  ];

  # monitor (and mouse) config for hyprland
  home.file.".config/hypr/monitors.lua".source = ./lua/monitors.lua;

  stylix = {
    targets = {
      kde.enable = false;
      # zathura.enable = false;
    };
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      preload = [ "${pc-background}" ];
      wallpaper = [
        "DP-2,${pc-background}" # TODO: monitors.lua uses DP-1, not DP-2 — check which is correct
        "DP-3,${pc-background}"
      ];
    };
  };

  # set background for lock screen using custom option
  programs.hyprlock.backgroundImage = pc-background;

  # set the font size and shell for foot (per-host because I want different font sizes on different hosts)
  xdg.configFile."foot/foot.ini".text = ''
    # -*- conf -*-

    shell=fish
    font=IntoneMono NFP:size=12
  '';

  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "24.05";

}
