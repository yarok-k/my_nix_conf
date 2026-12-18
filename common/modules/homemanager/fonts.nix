{ pkgs, pkgs-unstable, inputs, ... }:
{
  home.packages = [
    pkgs.corefonts
    pkgs.vista-fonts
  ];
}
