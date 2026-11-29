# Omarchy User Switch

<p>
  <a href="https://omarchy.org/"><img alt="Built for Omarchy" src="https://img.shields.io/badge/built%20for-Omarchy-8aadf4?style=for-the-badge"></a>
  <img alt="Omarchy Quattro" src="https://img.shields.io/badge/Omarchy-Quattro-c6a0f6?style=for-the-badge">
  <img alt="Bar widget" src="https://img.shields.io/badge/kind-bar%20widget-91d7e3?style=for-the-badge">
  <img alt="System category" src="https://img.shields.io/badge/category-System-a6da95?style=for-the-badge">
  <img alt="MIT license" src="https://img.shields.io/badge/license-MIT-f5a97f?style=for-the-badge">
</p>

<p>
  <img alt="Tag: bar" src="https://img.shields.io/badge/tag-bar-494d64?style=flat-square">
  <img alt="Tag: system" src="https://img.shields.io/badge/tag-system-494d64?style=flat-square">
</p>

**Plugin ID:** `daniel.user-switch` · **Version:** `1.0.0` · **Marketplace category:** `System` · **Tags:** `bar`, `system`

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
