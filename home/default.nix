{ inputs, pkgs, ... }:

{

  # This file controls all the home-manager stuff that is common to all my machines.

  imports = [
    ./hypr
    ./fish
    ./nvim
    ./zathura
    ./wlogout
    ./yazi.nix
    ./waybar
    # ./rofi
    ./fuzzel
    ./zen-browser
  ];

  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "liamwb";
  home.homeDirectory = "/home/liamwb";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "liamwb";
        email = "liam.woodbaker@gmail.com";
      };
      credential.helper = "${pkgs.git.override { withLibsecret = true; }}/bin/git-credential-libsecret";
    };
  };

  # set default applications
  xdg = {
    desktopEntries = {
      handle-textedit = {
        name = "TextEdit Handler";
        exec = "handle-textedit %U";
        categories = [ "Application" ];
        mimeType = [ "x-scheme-handler/textedit" ];
      };
    };

    mimeApps.enable = true;
    mimeApps.defaultApplications = {
      "application/pdf" = [ "org.pwmt.zathura.desktop" ];
      "x-scheme-handler/textedit" = [ "handle-textedit.desktop" ];
      "text/html" = "zen.desktop";
      "application/xhtml+xml" = "zen.desktop";
      "x-scheme-handler/http" = "zen.desktop";
      "x-scheme-handler/https" = "zen.desktop";
      "x-scheme-handler/about" = "zen.desktop";
      "x-scheme-handler/unknown" = "zen.desktop";
      "image/png" = "qimgv.desktop";
      "image/jpeg" = "qimgv.desktop";
      "image/gif" = "qimgv.desktop";
      "image/webp" = "qimgv.desktop";
      "image/bmp" = "qimgv.desktop";
      "image/tiff" = "qimgv.desktop";
      "image/svg+xml" = "qimgv.desktop";
      "image/avif" = "qimgv.desktop";
      "image/heif" = "qimgv.desktop";
      "image/x-icon" = "qimgv.desktop";
    };
    # Firefox wrote its own ~/.config/mimeapps.list; let home-manager replace it
    configFile."mimeapps.list".force = true;
  };

  home.sessionVariables = {
    LYEDITOR = "nvr -s +:'dr %(file)s | call cursor(%(line)s,%(char)s+1)'";
  };

  fonts.fontconfig.enable = true; # make fonts installed via HM discoverable

  # disable stylix for waybar since I have a custom module
  stylix.targets.waybar.enable = false;
  stylix.targets.rofi.enable = false;
  stylix.targets.hyprlock.enable = false;

  home.packages = with pkgs; [
    firefox
    # chromium  # I don't want this on the phd machine because ubuntu sucks
    zotero
    # sage
    pear-desktop # youtube music
    vscode
    ookla-speedtest # cli speedtest
    packet # quick share client
    fish # friendly shell
    starship # terminal customisation
    foot # terminal emulator
    lsd # ls with icons
    fzf

    vesktop # discord

    fastfetch
    pokeget-rs # important for drip

    # messaging
    teams-for-linux
    zoom-us
    signal-desktop
    slack

    onedrive
    openvpn
    # android-studio
    texliveFull
    # inkscape # required for including svgs in latex documents
    xclip
    wl-clipboard
    vlc
    jellyfin-media-player
    yazi # terminal file manager
    bat # cat but with colours
    dust # disk usage terminal utility
    # ncspot  # terminal spotify client (requires premium)
    pom # terminal pomodoro timer
    wiki-tui # wikipedia tui
    tldr # tldr for man pages
    obs-studio
    zathura # pdf viewer
    pdfarranger

    base16-schemes # collection of colour schemes

    bottom # perfomance info
    btop # perfomance info
    nvtop # gpu utilisation info

    smassh # monkeytype tui
    libreoffice-qt # libreoffice that doesn't look like shite
    scribus
    telegram-desktop
    calibre # ebooks

    # photography
    qimgv
    rapidraw # raw editor

    # neovim
    luajitPackages.jsregexp # dependency for LuaSnips
    fd # like find, nvim wants it
    neovim-remote # nvr for point-and-click with lilypond-suite
    nil # nix language server for nix ide
    nvd

    # packages for hyprland
    kitty
    hyprland
    hyprpaper
    hypridle
    hyprcursor
    waybar
    rofi # up launcher
    fuzzel # another launcher
    networkmanagerapplet
    brightnessctl # for screen brightness
    blueman # bluetooth
    pavucontrol # auio controller?
    mako
    libnotify
    wlogout
    grimblast

    gnome-keyring
    seahorse
    libsecret

    opencode # it's a fun free AI agent

    ## For ENG2005 Stack Work
    maxima
    wxmaxima
  ];

  home.shellAliases = {
    ls = "lsd";
  };

}
