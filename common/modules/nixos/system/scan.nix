{ config, lib, ... }:
{
  config = lib.mkIf (config.networking.hostName == "yarok-laptop") {
    services.fprintd.enable = true;

    # Отпечаток вместо пароля для sudo (с fallback на пароль, если не задано иное)
    security.pam.services.sudo.fprintAuth = true;

    # При необходимости — для входа/разблокировки сессии (имя сервиса зависит от DE/WM/lockscreen)
    security.pam.services.login.fprintAuth = true;
    security.pam.services.hyprlock.fprintAuth = true;
  };
}
