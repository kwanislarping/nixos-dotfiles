{ pkgs, ... }:

{
    programs.firefox = {
        enable = true;
        profiles.default = {
            id = 0;
            name = "default";
            isDefault = true;

            settings = {
                "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
                "gfx.webrender.all" = true;
                "widget.wayland.opaque-region.enabled" = false;
                "devtools.chrome.enabled" = true;
                "devtools.debugger.remote-enabled" = true;
                "browser.tabs.inTitlebar" = 1;
                "browser.startup.page" = 3;
                "browser.newtabpage.activity-stream.showSponsored" = false;
                "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
                "browser.newtabpage.activity-stream.feeds.telemetry" = false;
                "browser.ping-centre.telemetry" = false;
                "svg.context-properties.content.enabled" = true;
                "browser.nova.enabled" = false;
            };
        };
    };
    home.file.".config/mozilla/firefox/default/chrome" = {
        source = ./chrome;
        recursive = true;
    };
}
