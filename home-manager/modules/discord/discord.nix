{ spkgs, ... }:
{
  programs.discord = {
    enable = true;
    package = spkgs.discord;
  };
}
