{pkgs, ...}:
{
  home.packages =[
    pkgs.telegram-desktop
  ];
  home.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "xdgdesktopportal";
  };
}
