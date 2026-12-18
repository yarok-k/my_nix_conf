{ pkgs, ... }:
{
  home.packages = [
      pkgs.fastfetch
    ];
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        color = {
          "1" = "cyan";
          "2" = "magenta";
          "3" = "white";
          "4" = "cyan";
          "5" = "magenta";
          "6" = "white";
        };
      };
      modules = [
        {
          type = "title";
          color = {
            user = "magenta";
            at = "white";
            host = "magenta";
          };
        }
        "separator"
        "os"
        "host"
        "kernel"
        "uptime"
        "packages"
        "shell"
        "de"
        "wm"
        "terminal"
        "cpu"
        "gpu"
        "memory"
      ];
    };
  };
}
