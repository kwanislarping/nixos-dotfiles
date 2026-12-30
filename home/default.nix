{ config, pkgs, inputs, ... }: {

    imports = [
        ./fish.nix
        ./ghostty.nix
        ./git.nix
        ./gtk.nix
        ./superfile
        ./glimpse
        ./nvim
        ./fuzzel
        ./niri
        ./firefox
    ];

	home.username = "kwan";
	home.homeDirectory = "/home/kwan";
	home.stateVersion = "26.11";

	programs.home-manager.enable = true;

	xdg.enable = true;
	xdg.userDirs = {
		enable = true;
		createDirectories = true;
	};

	home.packages = with pkgs; [
		adwaita-icon-theme
        go-mtpfs
        fuzzel
        (import ./icons.nix { inherit pkgs; })
        adwsteamgtk
        hydralauncher
        mangohud
	];

    home.pointerCursor = {
        enable = true;
        package = pkgs.simp1e-cursors;
        name = "Simp1e-Tokyo-Night";
        size = 24;
        gtk.enable = true;
        x11.enable = true;
    };

	fonts.fontconfig = {
        enable = true;
        defaultFonts = {
            sansSerif = ["Google Sans Code" "Sarabun"];
            monospace = ["Google Sans Code" "Sarabun"];
        };
        configFile."60-thai-sarabun.conf".text = ''
            <?xml version="1.0"?>
            <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
            <fontconfig>
                <match target="pattern">
                    <test name="lang" compare="contains">
                        <string>th</string>
                    </test>
                    <edit name="family" mode="prepend" binding="strong">
                        <string>Sarabun</string>
                    </edit>
                </match>
            </fontconfig>
        '';
    };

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
}
