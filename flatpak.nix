{ ... }:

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
    ];

    # Optional: make sure Flatpak apps inherit your Tokyo Night cursor & icons
    overrides.settings.global = {
      Context.filesystems = [
        "/nix/store:ro"
        "xdg-data/icons:ro"
      ];
      Environment = {
        XCURSOR_THEME = "Simp1e-Tokyo-Night";
        XCURSOR_SIZE = "24";
      };
    };
  };
}
