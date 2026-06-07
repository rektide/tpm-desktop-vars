# tpm-desktop-vars

TPM plugin that passes desktop and Wayland environment variables through to tmux sessions via `update-environment`.

Without this, new tmux sessions lose access to display sockets, D-Bus, auth agents, and other desktop session state. Programs that need these (GUI apps, `ssh-agent`, `pass`, clipboard managers, etc.) break inside tmux.

## Variables

Appended to `update-environment` with `set-option -ga`, so existing entries are preserved.

| Group           | Variables                                                                                                                                    |
| --------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| Wayland/Display | `WAYLAND_DISPLAY` `DISPLAY` `NIRI_SOCKET`                                                                                                    |
| D-Bus           | `DBUS_SESSION_BUS_ADDRESS`                                                                                                                   |
| XDG             | `XDG_RUNTIME_DIR` `XDG_CURRENT_DESKTOP` `XDG_SESSION_DESKTOP` `XDG_SESSION_TYPE` `XDG_SESSION_CLASS` `XDG_SEAT` `XDG_VTNR` `DESKTOP_SESSION` |
| GDM             | `GDMSESSION` `GDM_LANG` `DESKTOP_STARTUP_ID`                                                                                                 |
| Auth            | `SSH_AUTH_SOCK` `GPG_AGENT_INFO` `XAUTHORITY`                                                                                                |
| UI/Theming      | `XCURSOR_SIZE` `XCURSOR_THEME` `COLORTERM`                                                                                                   |
| Kitty           | `KITTY_WINDOW_ID` `KITTY_PID` `KITTY_PUBLIC_KEY` `KITTY_LISTEN_ON` `KITTY_INSTALLATION_DIR` `TERMINFO`                                       |
| General         | `HOME` `LANG` `TZ` `PAGER` `TERM` `PATH` `SHELL` `USER` `USERNAME` `LOGNAME`                                                                 |

## Install

Add to your TPM plugin list in `tmux.conf`:

```
set -g @plugin 'rektide/tpm-niri'
```

Reload tmux (`prefix + I` to install, or restart tmux).

## Local development

Symlink the checkout into your TPM plugins directory so the plugin manager sees it as installed:

```sh
ln -s ~/src/tpm-niri ~/.local/share/tmux/plugins/tpm-niri
```

Then reload tmux config:

```sh
tmux source-file ~/.tmux.conf
```
