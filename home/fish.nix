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
        functions.spf = ''
            set spf_last_dir "$HOME/.local/state/superfile/lastdir"
            command spf $argv
            if test - f "$spf_last_dir"
                source "$spf_last_dir"
                rm -f -- "$spf_last_dir"
            end
        '';
	};
}
