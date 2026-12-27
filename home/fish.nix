{ ... }: {
    programs.fish = {
		enable = true;
		interactiveShellInit = ''
			set fish_greeting
		'';
        shellAbbrs = {
            l = "less -S";
            mp = "mkdir -p ~/phone3a && go-mtpfs ~/phone3a &";
            up = "umount ~/phone3a";
            spf = "superfile";
            c = "clear";
            ff = "fetch --infinite";
            nrs = "nh os switch ~/nixos-dotfiles";
        };
	};
}
