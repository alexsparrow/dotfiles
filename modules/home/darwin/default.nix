{ pkgs, ... }:
{
  home.packages = with pkgs; [
    aerospace
    calm # calendar, from the calm flake input via ../../../overlays
    discord
    firefox
    slack
    spotify
    zotero
  ];
}
