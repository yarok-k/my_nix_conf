{ lib, config, ... }:
{
  config = lib.mkMerge [
    {
      security.apparmor = {
        enable = true;
        killUnconfinedConfinables = true;
      };

      services.fail2ban = {
        enable = true;
        maxretry = 3;
        bantime = "3h";
        bantime-increment = {
          enable = true;
          multipliers = "1 2 4 8 16 32 64";
          maxtime = "168h";
        };
        ignoreIP = [
          "127.0.0.1/8"
          "::1"
        ];
      };
    }

    (lib.mkIf (config.networking.hostName == "yarok-laptop") {
      services.fprintd.enable = true;
      security.pam.services.sudo.fprintAuth = true;
      security.pam.services.login.fprintAuth = true;
      # security.pam.services.hyprlock.fprintAuth = true;
    })
  ];
}
