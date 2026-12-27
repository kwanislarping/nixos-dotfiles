{ ... }: {
    xdg.configFile = {
        "glimpse/config.toml".source = ./config.toml;
        "glimpse/panel.toml".source = ./panel.toml;
        "glimpse/styles.css".source = ./styles.css;
    };
}
