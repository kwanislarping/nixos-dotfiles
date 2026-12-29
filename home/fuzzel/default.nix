{ pkgs, ... }: {
    home.packages = with pkgs; [
    fuzzel
    ];
    xdg.configFile."fuzzel/fuzzel.ini".source = ./fuzzel.ini;
    xdg.configFile."fuzzel/theme.ini".source = ./theme.ini;
}
