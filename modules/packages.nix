{
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [

    ########################################################
    # Terminal Tools
    ########################################################

    git
    curl
    wget
    htop
    btop
    neovim

    ########################################################
    # Browsers
    ########################################################

    firefox
    vivaldi
    ladybird

    ########################################################
    # KDE Applications
    ########################################################

    kdePackages.dolphin
    kdePackages.kate
    kdePackages.konsole
    ark

    ##########################################################
    # Development
    ##########################################################
    
    vscode
    #jetbrains.clion
    zed-editor
    mistral-vibe

    ########################################################
    # Utilities
    ########################################################

    unzip
    zip
    file
    tree
    feh
    ffmpeg
    pciutils
    brightnessctl
    dmidecode
    xrandr
    kdePackages.kdeconnect-kde
    vivaldi-ffmpeg-codecs
    appimage-run
    zellij

    ########################################################
    # Applications
    ########################################################

    vlc
    libreoffice
    thunderbird
    lmstudio
    threema-desktop
    
  ];

  ##########################################################
  # Git
  ##########################################################

  programs.git.enable = true;
}