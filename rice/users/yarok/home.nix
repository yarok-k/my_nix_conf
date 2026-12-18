{ pkgs, pkgs-unstable, ... }:

{
  home.stateVersion = "26.05"; # Ваша версия состояния Home Manager
  imports = [
    ../../modules/homemanager
  ];

  home.packages = with pkgs; [
    nautilus
    alacritty
    nwg-drawer
    fuzzel
    adwaita-icon-theme
    swaybg
  ];
}
