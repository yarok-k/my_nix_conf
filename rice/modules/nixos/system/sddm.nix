{...}:
{
  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  security.polkit.enable = true;
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (
        action.id.indexOf("org.freedesktop.udisks2.filesystem-mount") === 0 &&
        subject.user === "sddm"
      ) {
        return polkit.Result.NO;
      }
    });
  '';
}
