{ pkgs, ... }:
{
  programs = {
    gamemode.enable = true;

    steam = {
      enable = true;
      gamescopeSession.enable = true;
      extraPackages = with pkgs; [
        migu
      ];
      extraCompatPackages = [ pkgs.proton-ge-bin ];
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
    };

    gamescope = {
      enable = true;
      enableWsi = true;
      capSysNice = false;
    };
  };
}
