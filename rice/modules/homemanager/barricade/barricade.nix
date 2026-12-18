{ lib, config, pkgs, inputs, hostname, ... }:
let
  barricadeDir = "${config.home.homeDirectory}/Dotfiles/nixos/rice/modules/homemanager/barricade";
  hostDir = if hostname == "yarok-pc" then "desktop" else "laptop";
in
{
  home.packages = [
    inputs.barricade-bar.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.barricade-sound.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.barricade-wallpaper.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.barricade-notifications.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  xdg.configFile = {
    "barricade/config.bst".source =
      config.lib.file.mkOutOfStoreSymlink "${barricadeDir}/${hostDir}/config.bst";

    "barricade/style.css".source =
      config.lib.file.mkOutOfStoreSymlink "${barricadeDir}/common/style.css";

    "barricade/outputs.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${barricadeDir}/${hostDir}/outputs.kdl";

    "barricade/barricade.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${barricadeDir}/common/barricade.kdl";
  };
}
