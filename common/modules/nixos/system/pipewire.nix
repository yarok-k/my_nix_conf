{ config, lib, pkgs, ... }:
{
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    jack.enable = true;
  };
  services.pipewire.wireplumber.extraConfig."51-minifuse2" = {
    "monitor.alsa.rules" = [
      {
        matches = [
          {
            "device.name" = "~alsa_card\\.usb-ARTURIA_MiniFuse_2.*";
          }
        ];
        actions = {
          update-props = {
            "api.alsa.split-enable" = false;
            "api.alsa.use-acp" = true;
            "api.acp.auto-profile" = true;
            "api.acp.auto-port" = true;
          };
        };
      }
    ];
  };
}
