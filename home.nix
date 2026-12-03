#Home is for shared user apps and configurations files
{ config, pkgs, inputs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/dotfiles";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

  configs = {
    nvim = "nvim";
    niri = "niri";
    wezterm = "wezterm";
    # rofi = "rofi";
    noctalia = "noctalia";
    # noctalia-greeter = "noctalia-greeter";
    clangd = "clangd";
    tmux = "tmux";
};
in
{
  home.username = "emil";
  home.homeDirectory = "/home/emil";
  home.stateVersion = "26.05";
  
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia.enable = true;
  # Applications

  # Services

programs.zsh = {
  enable = true;
  enableCompletion = true;

  autosuggestion.enable = true;
  syntaxHighlighting.enable = true;

  oh-my-zsh = {
    enable = true;
    theme = "";
  };

  initContent = ''
    source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    [[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
  '';
};

  programs.git.enable = true;

  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };


  # Bash
  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos, btw";
    };
  };
  
  programs.zoxide = {
      enable = true;
      enableZshIntegration = true;
    };
  home.file.".p10k.zsh".source = create_symlink "${dotfiles}/zsh/.p10k.zsh";

  # Symlink configuration files
  xdg.configFile = builtins.mapAttrs
    (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
      recursive = true;
    })
    configs;

gtk = {
  enable = true;
  colorScheme = "dark";

  theme = {
    name = "Gruvbox-Dark";
    package = pkgs.gruvbox-gtk-theme;
  };

  iconTheme = {
    name = "Papirus-Dark";
    package = pkgs.papirus-icon-theme;
  };

  gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
};
  # Packages
  home.packages = with pkgs; [
    xwayland-satellite
    neovim
    ripgrep
    fd
    fzf
    lazygit
    tree-sitter
    nil
    nixpkgs-fmt
    nodejs
    unzip
    rofi
    thunar
    spotify
    discord
    yazi

    zsh-powerlevel10k
    meslo-lgs-nf

    gdb
    gcc
    cmake
    ninja
    clang-tools
    minicom
    openocd
    usbutils
    wireshark
    distrobox

  ];
}

