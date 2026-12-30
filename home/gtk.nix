{ pkgs, ... }:

{
  gtk = {
    enable = true;

    theme = {
      name = "Tokyonight-Dark";
      package = pkgs.tokyonight-gtk-theme;
    };

    # iconTheme = {
    #   name = "Papirus-Dark"; # optional, pairs nicely with Tokyo Night
    #   package = pkgs.papirus-icon-theme;
    # };

    # GTK4 / Libadwaita apps (like Varia) need this to actually respect the theme
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = true;
    };
  };

  # Ensure libadwaita / GTK4 apps pick up the theme CSS
xdg.configFile."gtk-4.0/gtk.css".text = ''
    @define-color accent_color #7aa2f7;
    @define-color accent_bg_color #7aa2f7;
    @define-color accent_fg_color #1a1b26;
    @define-color window_bg_color #1a1b26;
    @define-color window_fg_color #c0caf5;
    @define-color view_bg_color #16161e;
    @define-color view_fg_color #c0caf5;
    @define-color headerbar_bg_color #16161e;
    @define-color headerbar_fg_color #c0caf5;
    @define-color headerbar_backdrop_color #1a1b26;
    @define-color card_bg_color #24283b;
    @define-color card_fg_color #c0caf5;
    @define-color dialog_bg_color #1a1b26;
    @define-color dialog_fg_color #c0caf5;
    @define-color popover_bg_color #24283b;
    @define-color popover_fg_color #c0caf5;
    @define-color sidebar_bg_color #16161e;
    @define-color sidebar_fg_color #c0caf5;
    @define-color sidebar_backdrop_color #16161e;
'';

  # Needed on Wayland so dconf-aware GTK apps switch to dark mode
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
}
