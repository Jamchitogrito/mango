#!/usr/bin/env bash
# ~/.config/mango/autostart.sh

# 1. окружение для D-Bus/systemd — порталы и уведомления
dbus-update-activation-environment --systemd \
  WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP 2>/dev/null

# 2. уведомления
if command -v mako >/dev/null && ! pgrep -x mako >/dev/null; then
    mako &
fi

# 2.5. панель
if command -v waybar >/dev/null && ! pgrep -x waybar >/dev/null; then
    waybar &
fi

# 3. буфер: персистентность + история
CLIP_PERSIST="$HOME/.cargo/bin/wl-clip-persist"
if [ -x "$CLIP_PERSIST" ] && ! pgrep -x wl-clip-persist >/dev/null; then
    "$CLIP_PERSIST" \
        --clipboard regular \
        --selection-size-limit 10485760 \
        --reconnect-tries INF \
        --reconnect-delay 500 \
        --disable-timestamps &
fi

if command -v cliphist >/dev/null; then
    pgrep -f "wl-paste --type text"  >/dev/null || wl-paste --type text  --watch cliphist store &
    pgrep -f "wl-paste --type image" >/dev/null || wl-paste --type image --watch cliphist store &
fi

# 4. idle + автолок
if command -v swayidle >/dev/null && ! pgrep -x swayidle >/dev/null; then
    swayidle -w \
        timeout 300  "$HOME/.config/mango/scripts/lock.sh" \
        timeout 330  'wlopm --off "*"' \
        resume       'wlopm --on "*"'  \
        before-sleep "$HOME/.config/mango/scripts/lock.sh" &
fi