{ config, pkgs, inputs, ... }:
{
  home.packages = [
    inputs.barricade-bar.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.barricade-sound.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.barricade-wallpaper.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.barricade-notifications.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  xdg.configFile."barricade/config.bst".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/Dotfiles/nixos/rice/modules/rice/home/barricade/config.bst";
  xdg.configFile."barricade/style.css".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/Dotfiles/nixos/rice/modules/rice/home/barricade/style.css";
  xdg.configFile."barricade/outputs.kdl".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/Dotfiles/nixos/rice/modules/rice/home/barricade/outputs.kdl";
  xdg.configFile."barricade/barricade.kdl".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/Dotfiles/nixos/rice/modules/rice/home/barricade/barricade.kdl";
}
