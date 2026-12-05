{...}:
{
  security.apparmor = {
    enable = true;
    killUnconfinedConfinables = true;
  };
  services.fail2ban = {
    enable = true;
    maxretry = 3;
    bantime = "1h";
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
