# Mango Config (Ultramarine / Fedora)

Конфигурация Wayland-композитора **Mango** для личного использования. Репозиторий содержит `config.conf`, скрипты автозапуска, блокировки экрана и вспомогательные утилиты.

---

## Содержание

- [Установка Mango](#установка-mango)
- [Зависимости (Core / Mango)](#зависимости-core--mango)
- [Зависимости для конфигов](#зависимости-для-конфигов)
- [Установка одной командой](#установка-одной-командой-fedora--ultramarine)
- [Размещение конфигов](#размещение-конфигов)
- [Структура репозитория](#структура-репозитория)
- [Известные нюансы](#известные-нюансы)
- [Ссылки](#ссылки)

---

## Установка Mango

На Fedora (Ultramarine) проще всего установить из репозитория Terra:

```bash
sudo dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release
sudo dnf install mangowm
```

Если пакет называется иначе или нужна сборка из исходников — см. официальную вики Mango.

---

## Зависимости (Core / Mango)

Эти пакеты нужны для работы самого композитора. Большинство уже подтягивается пакетом `mangowm`, но при сборке из исходников или на минимальной системе их нужно ставить явно.

| Пакет | Назначение |
|-------|------------|
| `wayland`, `wayland-protocols` | Базовые протоколы Wayland |
| `wlroots` (>= 0.19/0.20 в зависимости от версии Mango) | Ядро композитора |
| `scenefx` | Эффекты (blur, shadows, border_radius) |
| `libinput` | Обработка ввода |
| `libdrm`, `pixman` | Графика |
| `libxkbcommon`, `xkeyboard-config` | Раскладка клавиатуры |
| `libdisplay-info`, `libliftoff`, `hwdata`, `seatd`, `pcre2` | Прочие зависимости композитора |
| `xorg-xwayland`, `libxcb` | Поддержка X11-приложений (XWayland) |

> На Fedora: `sudo dnf install wayland-devel wayland-protocols-devel wlroots-devel scenefx-devel libinput-devel libdrm-devel libxkbcommon-devel pixman-devel libdisplay-info-devel libliftoff-devel hwdata seatd pcre2-devel xorg-xwayland libxcb-devel`

---

## Зависимости для конфигов

Это утилиты, которые **напрямую вызываются** в `config.conf`, `autostart.sh` или `lock.sh`. Без них соответствующие биндинги/автозапуск будут молча падать.

### Терминал и лаунчер

| Пакет | Где используется |
|-------|------------------|
| `kitty` | `bind=Super,t` (терминал), scratchpad `kitty-float` |
| `rofi` (Wayland-сборка / `rofi-wayland` на Fedora) | `bind=Alt,space` (drun) |

### Уведомления и буфер обмена

| Пакет | Где используется |
|-------|------------------|
| `mako` | `autostart.sh` — демон уведомлений |
| `wl-clipboard` (`wl-copy` / `wl-paste`) | Скриншоты, `cliphist` |
| `wl-clip-persist` | `autostart.sh` — сохранение буфера между сессиями |
| `cliphist` | `autostart.sh` — история буфера |

### Блокировка и простои

| Пакет | Где используется |
|-------|------------------|
| `swaylock` (или `swaylock-effects`) | `lock.sh` — с эффектами blur/clock/indicator |
| `swayidle` | `autostart.sh` — таймауты блокировки и выключения экрана |
| `wlopm` | `autostart.sh` — выключение/включение вывода при простое |

### Скриншоты

| Пакет | Где используется |
|-------|------------------|
| `grim` | `bind = none, Print` и `SUPER, Print` |
| `slurp` | Выбор области для скриншота |

### Аудио и яркость

| Пакет | Где используется |
|-------|------------------|
| `brightnessctl` | `XF86MonBrightnessUp` / `Down` |
| `wireplumber` (`wpctl`) | `XF86AudioRaiseVolume` / `LowerVolume` / `Mute` |
| `playerctl` | `XF86AudioNext` / `Prev` / `Play` |

### Обои и политики

| Пакет | Где используется |
|-------|------------------|
| `swaybg` | `exec_once` — статичные обои |
| `xfce-polkit` | `exec_once` — агент polkit (Fedora/Ultramarine) |
| `xdg-desktop-portal-wlr` | Портал для скриншотов и file picker (рекомендуется) |

### Приложения из биндингов

| Пакет | Где используется |
|-------|------------------|
| `dolphin` | Scratchpad `org.kde.dolphin`, `bind=Super,X` |
| `helium-browser-bin` (или `helium-browser`) | `bind=Super,d` |

> На Fedora пакет `helium-browser` может называться иначе или отсутствовать в официальных репах. Если браузера нет — замени команду в `bind=Super,d` на свой браузер.

---

## Опционально / не критично

Эти вещи упоминаются в конфиге, но **закомментированы** или не являются обязательными:

- `mpvpaper` + `mpv` — для `liveWallpaper.sh` (сейчас `exec_once` с живыми обоями закомментирован).
- `qt5ct` / `qt6ct` — если используешь Qt-приложения и хочешь единый вид.

---

## Установка одной командой (Fedora / Ultramarine)

```bash
sudo dnf install \
  kitty rofi-wayland mako wl-clipboard wl-clip-persist cliphist \
  swaylock swayidle wlopm grim slurp brightnessctl playerctl \
  swaybg xfce-polkit xdg-desktop-portal-wlr dolphin
```

`wireplumber` и `wpctl` обычно уже стоят в Fedora/Ultramarine по умолчанию.

Если нужен `swaylock-effects` (для `--effect-blur` в `lock.sh`):

```bash
sudo dnf install swaylock-effects
# или, если нет в репах:
# sudo dnf copr enable alebastr/sway-extras && sudo dnf install swaylock-effects
```

---

## Размещение конфигов

```bash
git clone <этот-репозиторий> ~/.config/mango
chmod +x ~/.config/mango/scripts/*.sh
```

Убедись, что путь к обоям в `exec_once=swaybg -i ~/wallpapers/...` существует, или замени его на свой.

---

## Структура репозитория

```
~/.config/mango/
├── config.conf          # Основной конфиг Mango
├── autostart.sh         # Автозапуск (уведомления, буфер, idle)
└── scripts/
    ├── lock.sh          # Блокировка экрана (swaylock)
    └── liveWallpaper.sh # Живые обои (mpvpaper, опционально)
```

---

## Известные нюансы

1. **`window_rule` для Dolphin**: в конфиге есть два правила для `org.kde.dolphin` — одно помечает окно как named scratchpad, второе (в конце) делает его floating. Если Dolphin ведёт себя странно, проверь порядок и приоритет правил.
2. **`disable_trackpad` / `mouse_natural_scrolling`**: изменения применяются только после перелогина (об этом сказано в комментариях конфига).
3. **`lock.sh`**: если `swaylock` не поддерживает какие-то флаги (`--effect-blur` требует `swaylock-effects`), установи `swaylock-effects` вместо обычного `swaylock` или убери неподдерживаемые опции.
4. **`liveWallpaper.sh`**: требует `mpvpaper`. Если не нужен — оставь `exec_once` с `swaybg` включённым, а живыми обоями не пользуйся.
5. **`bind=NONE,XF86AudioPlay,spawn,playerctl play-pausei`**: в конце команды опечатка — `play-pausei` вместо `play-pause`. Исправь на `playerctl play-pause`.
6. **`window_rule=app_id:Happ,...`**: правило для приложения с `app_id:Happ` — проверь, что это за приложение, иначе правило бесполезно.

---

## Ссылки

- Документация Mango: https://mangowm.github.io
- Wiki: https://github.com/DreamMaoMao/mango/wiki
- Репозиторий: https://github.com/DreamMaoMao/mangowc
- swaylock-effects: https://github.com/jirutka/swaylock-effects
- mpvpaper: https://github.com/GhostNaN/mpvpaper