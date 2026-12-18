{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:
{
  home.stateVersion = "26.05"; # Ваша версия состояния Home Manager
  imports = [
    ../../modules/homemanager
  ];
  home.packages = [
    #stable pakages
    pkgs.obsidian
    pkgs.nextcloud-client
    pkgs.onlyoffice-desktopeditors
    pkgs.tree
    #unstable pakages
    pkgs-unstable.zed-editor
    pkgs-unstable.spotify
  ];

}
