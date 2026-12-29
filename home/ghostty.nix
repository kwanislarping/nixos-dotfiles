{ ... }: {
    programs.ghostty = {
		enable = true;
		enableFishIntegration = true;
		settings = {
            theme = "TokyoNight Night";
			font-family = [ "Google Sans Code" "Symbols Nerd Font Mono" "Sarabun" ];
			font-size = 12;

			background-opacity = 0.9;
			background-blur = true;
			window-padding-x = 12;
			window-padding-y = 12;

            mouse-hide-while-typing = true;

            confirm-close-surface = false;
		};
	};
}
