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

	fonts.fontconfig.enable = true;

	home.packages = with pkgs; [
		googlesans-code
		nerd-fonts.symbols-only
	];

	programs.fish = {
		enable = true;
		interactiveShellInit = ''
			set fish_greeting
		'';
	};

	programs.ghostty = {
		enable = true;
		enableFishIntegration = true;
		settings = {
			font-family = "Google Sans Code";
			font-size = 12;
			background-opacity = 0.85;
			background-blur = true;
			window-padding-x = 12;
			window-padding-y = 12;
		};
	};
}
