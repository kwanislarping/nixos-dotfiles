{ pkgs, ... }: {
    home.packages = [ pkgs.superfile];

    xdg.configFile = { 
        "superfile/config.toml".source = ./config.toml;
        "superfile/hotkeys.toml".source = ./hotkeys.toml;
        "superfile/theme".source = ./theme;
    };
}
