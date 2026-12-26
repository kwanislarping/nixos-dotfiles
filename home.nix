{ config, pkgs, inputs, ... }: {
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
		adwaita-icon-theme
        go-mtpfs
	];

	gtk = {
		enable = true;
		iconTheme = {
			name = "MonoIcons";
			package = pkgs.runCommand "mono-icon-theme" {} ''
				mkdir -p $out/share/icons
				cp -r ${inputs.mono-icons}/MonoIcons $out/share/icons/MonoIcons
			'';
		};
	};

	xdg.dataFile."icons/default/index.theme".text = ''
		[Icon Theme]
		Inherits=MonoIcons,Adwaita
	'';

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
            clr = "clear";
            ff = "fetch --infinite";
            nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#very-powerful-pc";
        };
	};

    xdg.configFile."glimpse/config.toml".text = ''
        #:schema /nix/store/bi5da1a1a15g2splhfk3zdbq2dyd84fb-glimpse-0.19.1/share/glimpse/config.schema.json
        # https://alex-oleshkevich.github.io/glimpse/config/
        
        [appearance]
        blur = true
        color-scheme = "dark"
        desktop-color-scheme = "dark"
    '';

    xdg.configFile."glimpse/panel.toml".text = ''
        #:schema /nix/store/bi5da1a1a15g2splhfk3zdbq2dyd84fb-glimpse-0.19.1/share/glimpse/config.schema.json
        # https://alex-oleshkevich.github.io/glimpse/config/
    '';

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
		};
	};
	programs.neovim = {
		enable = true;
		defaultEditor = true;

		plugins = with pkgs.vimPlugins; [
			tokyonight-nvim
		];

		extraLuaConfig = ''
			-- Disable line warping
			vim.opt.wrap = false
            vim.opt.list = true
            vim.opt.listchars = { extends = "", precedes = "",tab = "  ", trail = "·" }

			-- Use 4 spaces on Tab
			vim.opt.tabstop = 4
			vim.opt.shiftwidth = 4
			vim.opt.softtabstop = 4
			vim.opt.expandtab = true
			vim.opt.smartindent = true

			-- QOL
			vim.opt.number = true
			vim.opt.termguicolors = true
			vim.opt.mouse = "a"

			-- Colorscheme with transparent bg
			vim.cmd.colorscheme("tokyonight-night")
			vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
			vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
			vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
			vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })

            -- Brighter comments and line numbers
            vim.api.nvim_set_hl(0, "Comment", { fg = "#9aa5ce", italic = true })
            vim.api.nvim_set_hl(0, "LineNr", { fg = "#7aa2f7" })
            vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#c0caf5", bold = true })
		'';
	};

    programs.superfile = {
        enable = true;
    };
}
