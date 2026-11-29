# Omarchy User Switch

An Omarchy bar widget for switching to another local desktop user.

The widget opens a small confirmation panel. When confirmed, it locks the current session and asks SDDM to open the login flow for the configured target user. The current session keeps running in the background.

## Install

```bash
omarchy plugin add https://github.com/dhasdiel/omarchy-user-switch.git --enable
```

## Configure

Set the local account you want the button to switch to:

```bash
omarchy bar set daniel.user-switch targetUser OTHER_USERNAME
```

Restart or rescan the shell if it does not appear immediately:

```bash
omarchy-shell shell rescanPlugins
```

## Remove

```bash
omarchy plugin remove daniel.user-switch --yes
```

## Dependencies and requirements

- Omarchy Quattro with SDDM and systemd/logind
- `dbus-send` (normally installed with the system D-Bus tools)
- The target user must already exist and still authenticates with that user's password
- Runs entirely with the calling user's normal permissions; no network access or external service is used

## Files

- `manifest.json` — Omarchy plugin manifest
- `Widget.qml` — bar button and confirmation panel
- `switch-user.sh` — lock-and-switch helper
- `i18n/en.json` — English interface strings
