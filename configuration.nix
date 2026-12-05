{ config, pkgs, lib, inputs, ... }:

{

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot = {
    plymouth = {
	enable = true;
	theme = "bgrt";
    };
    consoleLogLevel = 0;
    initrd.verbose = false;

    kernelParams = [
	"quiet"
	"splash"
	"udev.log_level=3"
    ];
  };

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;
  #Open ports for spotify
  networking.firewall.allowedTCPPorts = [ 57621 ];
  networking.firewall.allowedUDPPorts = [ 5353 ];


 imports = [inputs.noctalia-greeter.nixosModules.default ];

  # Set your time zone.
  time.timeZone = "Europe/Oslo";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the GNOME Desktop Environment.
  # services.displayManager.gdm.enable = true;

 # Remember to run chmod o+x /home/emil /home/emil/dotfiles /home/emil/dotfiles/noctalia-greeter (or config wont work)
services.accounts-daemon.enable = true;
fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
  (google-fonts.override { fonts = [ "KaushanScript" ]; })
];
services.displayManager.noctalia-greeter = {
  enable = true;
  passwordless-sync-users = [ "emil" ];

  settings = {
    appearance = {
      scheme = "Synced";
      theme_mode = "dark";
      font_family = "Kaushan Script";
      hide_logo = true;
      wallpaper = {
        path = "${./walls/octopus.jpg}";
        fill_mode = "crop";
        blur = 0.02;
        tint = 0.15;
      };
    };

    keyboard = {
      layout = "no";
      numlock = true;
    };

    clock = {
      enabled = true;
      position = "top-center";
      time_format = "%H:%M";
      date_format = "%A, %d %B";
      time_font_size = 84;
      date_font_size = 34;
    };

    output = {
      scale = 1.0;
    };
  };
};

programs.niri.enable = true;
# services.desktopManager.gnome.enable = true;
systemd.user.services.niri.enableDefaultPath = false;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "no";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "no";

  security.polkit.enable = true;
  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."emil" = {
    isNormalUser = true;
    description = "Emil";
    shell = pkgs.zsh;
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  programs.zsh.enable = true;

  # Install firefox.
  programs.firefox.enable = true;
  # Thunar file manager integration
  programs.thunar.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true;
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
     wezterm
     btop
     neovim
     wget
   ];



nix.settings.experimental-features = [ "nix-command" "flakes"];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.:wq
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
