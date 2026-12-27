{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.initrd.kernelModules = ["amdgpu"];
  networking.hostName = "very-powerful-pc";
  # networking.wireless.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Bangkok";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "th_TH.UTF-8";
    LC_IDENTIFICATION = "th_TH.UTF-8";
    LC_MEASUREMENT = "th_TH.UTF-8";
    LC_MONETARY = "th_TH.UTF-8";
    LC_NAME = "th_TH.UTF-8";
    LC_NUMERIC = "th_TH.UTF-8";
    LC_PAPER = "th_TH.UTF-8";
    LC_TELEPHONE = "th_TH.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Use latest kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  users.users."kwan" = {
	isNormalUser = true;
	description = "kwanisyoung";
	extraGroups = [ "networkmanager" "wheel" ];
	shell = pkgs.fish;
	packages = with pkgs; [];
  };

services.displayManager.ly = {
	enable = true;
	settings = {
		animations = "matrix";
		clear_password = true;
	};
};

programs.fish.enable = true;

programs.neovim = {
	enable = true;
	defaultEditor = true;
	vimAlias = true;
	viAlias = true;
};

programs.niri.enable = true;

xdg.portal.enable = true;
security.polkit.enable = true;

swapDevices = [
	{
		device = "/swapfile";
		size = 8 * 1024;
	}
];

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
	wget
	curl
	unzip
	p7zip
	fetch
	git
	android-tools
   ];

fonts.packages = with pkgs; [
	googlesans-code
	nerd-fonts.symbols-only
];

  # Nix settings & auto-cleanup
  nix.settings.experimental-features = ["nix-command" "flakes"];
  nix.settings.auto-optimise-store = true;
  nix.gc = {
  	automatic = true;
	dates = "weekly";
	options = "--delete-older-than 14d";
  };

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
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  system.stateVersion = "26.11"; # Never change this

}
