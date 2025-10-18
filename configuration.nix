{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  services.getty.autologinUser = "sm";

  networking.hostName = "Piano";
  networking.networkmanager.enable = true;
  services.gnome.gnome-keyring.enable = true;

  time.timeZone = "America/New_York";

  hardware.enableRedistributableFirmware = true;
  programs.hyprland = {
	enable = true;
	xwayland.enable = true;
  }; 

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    #jack.enable = true;
  };

  users.users.sm = {
    isNormalUser = true;
    description = "Sm";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      tree
    ];
  };

   programs.firefox.enable = true;
   nixpkgs.config.allowUnfree = true;

   # $ nix search wget
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    kitty
    eza
    waybar
    foot
    fastfetch
    rofi
    neovim
    kdePackages.dolphin
    mpd
    mpc
    rmpc
    curl
    iwd
  ];
  fonts = {
    enableDefaultFonts = true;
    fontDir.enable = true;
    fonts = with pkgs; [
        corefonts
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-emoji
        font-awesome
        nerd-fonts.jetbrains-mono
    ];
    fontconfig = {
        enable = true;
        antialias = true;
        cache32Bit = true;
        hinting.autohint = true;
        hinting.enable = true;
        defaultFonts = {
            monospace = [ "JetBrainsMono Nerd Font" ];
            serif = [  "JetBrainsMono Nerd Font" "Noto Sans CJK JP" ];
            sansSerif = [ "JetBrainsMono Nerd Font" "Noto Sans CJK JP" ];
         };
     };
  };


  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "25.05";
}
