{ pkgs, pkgs-unstable, inputs, ... }:
{
  home.packages = [
    pkgs-unstable.vesktop
  ];
}
