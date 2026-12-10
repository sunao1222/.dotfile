{ pkgs, ... }:

{
  home.packages = with pkgs; [
    (wineWow64Packages.waylandFull.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [
        (pkgs.fetchurl {
          url = "https://raw.githubusercontent.com/fitudao3788/wine-patches/refs/heads/wine-11.0/patch/softdenchi-fixes.patch";
          sha256 = "0c8ih7p80ci69s68phzgq6bq80i475rwvd7rr0qq3l9svci5l453";
        })
      ];
    }))
    winetricks
  ];
}
