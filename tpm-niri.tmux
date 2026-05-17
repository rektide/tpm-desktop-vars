#!/usr/bin/env bash

wayland_display=(WAYLAND_DISPLAY DISPLAY NIRI_SOCKET)

dbus=(DBUS_SESSION_BUS_ADDRESS)

xdg=(
  XDG_RUNTIME_DIR
  XDG_CURRENT_DESKTOP
  XDG_SESSION_DESKTOP
  XDG_SESSION_TYPE
  XDG_SESSION_CLASS
  XDG_SEAT
  XDG_VTNR
  DESKTOP_SESSION
)

gdm=(GDMSESSION GDM_LANG DESKTOP_STARTUP_ID)

auth=(SSH_AUTH_SOCK GPG_AGENT_INFO XAUTHORITY)

ui=(XCURSOR_SIZE XCURSOR_THEME COLORTERM)

kitty=(
  KITTY_WINDOW_ID
  KITTY_PID
  KITTY_PUBLIC_KEY
  KITTY_LISTEN_ON
  KITTY_INSTALLATION_DIR
  TERMINFO
)

general=(HOME LANG TZ PAGER TERM PATH SHELL USER USERNAME LOGNAME)

all_vars=(
  "${wayland_display[@]}"
  "${dbus[@]}"
  "${xdg[@]}"
  "${gdm[@]}"
  "${auth[@]}"
  "${ui[@]}"
  "${kitty[@]}"
  "${general[@]}"
)

tmux set-option -ga update-environment " ${all_vars[*]}"
