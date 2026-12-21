{ upkgs, ... }:
{
  programs.discord = {
    enable = true;
    package = upkgs.discord;
  };
}
