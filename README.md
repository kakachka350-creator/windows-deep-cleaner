# 🧹 Windows Deep Cleaner (Disk C: & Disk D:)

![Windows](https://shields.io)
![PowerShell](https://shields.io)
![License](https://shields.io)

**EN** | [RU](#-описание-на-русском)

Lightweight `.bat` + PowerShell scripts for deep cleaning Windows 10/11 system cache, browser junk, GPU shaders, and Steam leftovers without installing third-party "optimizers".

## ✨ Features

### `Clean_Disk_C.bat`
* **Windows System:** Temporary files (`Temp`, `Prefetch`), old Windows Update downloads (`SoftwareDistribution\Download`), `CBS` logs, and crash dumps (`CrashDumps`).
* **Browsers (Safe — keeps passwords, cookies & history):** Deep cache (`Cache`, `Code Cache`, `GPUCache`, `Service Worker`, `ShaderCache`) for Chrome, Opera GX, Yandex Browser, and Edge.
* **GPU & Shaders:** DirectX & NVIDIA shader caches (`DXCache`, `GLCache`, `D3DSCache`) and old NVIDIA driver installers.
* **Apps & Dev Tools:** Discord cache, TikTok LIVE Studio cache, `pip`, `npm`, and `NuGet` caches + Recycle Bin.

### `Clean_Disk_D.bat`
* **Steam:** Stuck/unfinished downloads (`downloading`), unpacking temp files (`temp`), old shader caches (`shadercache`), client web cache (`httpcache`), and logs.
* **Games & Misc:** Game crash reports/logs, temporary folders, and Drive `D:` Recycle Bin.

## 🚀 How to Use
1. Close your browsers, Discord, and Steam (so cache files aren't locked).
2. Download `Clean_Disk_C.bat` and/or `Clean_Disk_D.bat` from the [Releases](../../releases) or directly from the repository.
3. Double-click the `.bat` file — it will automatically request Administrator privileges, clean the selected drive, and show how many gigabytes were freed.

---

## 🇷🇺 Описание на русском

Лёгкие `.bat` + PowerShell скрипты для глубокой очистки системного кэша Windows 10/11, мусора браузеров, шейдеров видеокарты и остатков обновлений Steam без установки сторонних «ускорителей».

### Что очищают скрипты
* **`Clean_Disk_C.bat`:** временные файлы Windows (`Temp`, `Prefetch`), архивы старых обновлений (`SoftwareDistribution\Download`), дампы сбоев, глубокий кэш Chrome, Opera GX, Yandex и Edge (**без удаления паролей, куки и истории**), кэш шейдеров NVIDIA/DirectX, Discord, TikTok LIVE Studio, `pip`/`npm`/`NuGet` и Корзину.
* **`Clean_Disk_D.bat`:** зависшие обновления Steam (`downloading`), временные файлы распаковки (`temp`), кэш шейдеров (`shadercache`), логи игр и Корзину диска `D:`.

### Как запустить
1. Закройте браузеры, Discord и Steam.
2. Скачайте нужный `.bat`-файл.
3. Запустите двойным кликом — скрипт сам запросит права Администратора, очистит диск и покажет количество освобождённых гигабайт.
## 📊 Real-World Results / Реальные результаты
* **Disk C:** freed up to **~28 GB** (Windows Update cache, NVIDIA installers, browser & GPU shader caches).
* **Disk D:** freed **30–40 GB** (stuck Steam downloads, unpacking temp files, and old game shader caches).
