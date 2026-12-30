{ pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    uninstallUnmanaged = true;

    # Optional: keep Flatpaks synced automatically
    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };

    # Add Flathub if you haven't already
    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];

    packages = [
        {
            flatpakref = "https://coderdayton.github.io/nightcap-mac/nightcap-mac.flatpakref";
            sha256 = "00bzqj9aqrqakmyadkf1f01x96nnkjaiiw8kw8mcxgm3n80rv9cd";
        }
        "io.github.giantpinkrobots.varia"
        rec {
            appId = "org.webosbrew.devman";
            sha256 = "3a28f0172280710dc19d9683f45cbca2f095e84c7ee32ee22ac8a4e3dcbe66c8";
            bundle = "${pkgs.fetchurl {
                url = "https://github.com/webosbrew/dev-manager-desktop/releases/download/v1.99.22/org.webosbrew.devman.flatpak";
                inherit sha256;
        }}";
      }
    ];

    # Optional: make sure Flatpak apps inherit your Tokyo Night cursor & icons
    overrides.settings.global = {
      Context.filesystems = [
        "/nix/store:ro"
        "xdg-data/icons:ro"
        "xdg-config/gtk-3.0:ro"
        "xdg-config/gtk-4.0:ro"
      ];
      Environment = {
        XCURSOR_THEME = "Simp1e-Tokyo-Night";
        XCURSOR_SIZE = "24";
        # GTK_THEME = "Tokyonight-Dark";
      };
    };
  };
}
