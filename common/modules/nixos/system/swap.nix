{ ... }:
{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50; # Выделяется динамически только при нехватке ОЗУ
  };

  boot.kernel.sysctl = {
    "vm.swappiness" = 150;              # Агрессивно сжимать неактивные страницы в zram
    "vm.watermark_boost_factor" = 0;    # Отключает лишнюю фрагментацию при пиках памяти
    "vm.watermark_scale_factor" = 125;  # Заранее освобождает страницы до наступления OOM
    "vm.page-cluster" = 0;              # Оптимизация чтения/записи для zram (без предвыборки как на HDD)
  };

  services.earlyoom = {
    enable = true;
    freeMemThreshold = 10;
    freeSwapThreshold = 15;
  };
}
