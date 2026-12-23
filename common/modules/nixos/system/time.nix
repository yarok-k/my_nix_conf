{ config, lib, pkgs, ... }:
{
  time.timeZone = "Europe/Moscow";
  # time.hardwareClockInLocalTime = true;
  services.chrony.enable = true;
}
