{ config, pkgs, ... }: {
	home.username = "kwan";
	home.homeDirectory = "/home/kwan";
	home.stateVersion = "26.11";

	# Let home-manager manage itself
	programs.home-manager.enable = true;

	# Automatically create folders
	xdg.enable = true;
	xdg.userDirs = {
		enable = true;
		createDirectories = true;
	};

	# User packages go here
	home.packages = with pkgs; [

	];
}
