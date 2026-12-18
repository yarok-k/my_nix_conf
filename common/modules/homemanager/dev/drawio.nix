{ pkgs-unstable, pkgs, ... }:
{
  services.flatpak = {
    packages = [
      "com.jgraph.drawio.desktop"
    ];
  };
}
