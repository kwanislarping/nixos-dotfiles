{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
        proton-ge-bin
    ];
    remotePlay.openFirewall = true;            # Steam Remote Play
    dedicatedServer.openFirewall = true;       # Source Dedicated Server hosting
    localNetworkGameTransfers.openFirewall = true; # Local network game transfers
  };

  # Lets games temporarily optimize CPU/GPU when launched
  programs.gamemode.enable = true;

  # Required for Steam / Proton / 32-bit Windows games
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
}
