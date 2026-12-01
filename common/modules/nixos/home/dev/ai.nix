{ pkgs, pkgs-unstable, inputs, ... }:
{
  home.packages = [
      pkgs.lmstudio
      pkgs.opencode
      pkgs-unstable.antigravity-cli
      pkgs-unstable.antigravity-ide
  ];
}
