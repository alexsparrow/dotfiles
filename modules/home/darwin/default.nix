{ pkgs, ... }:
{
  home.packages = with pkgs; [
    aerospace
    discord
    firefox
    slack
    spotify
  ];
}
