{ pkgs, pkgs-unstable, inputs, ... }:
{
  services.flatpak = {
    enable = true;
    # Автоматически добавляем репозиторий Flathub
    remotes = [{
      name = "flathub";
      location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
    }];
    # Обновлять Flatpak-приложения при сборке системы
    update.auto.enable = true;
  };
}
