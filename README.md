# dotfiles

Meine persönlichen Configs für [Omarchy](https://omarchy.org) (Arch + Hyprland), verwaltet mit [GNU Stow](https://www.gnu.org/software/stow/).

Enthalten sind nur Dinge, die ich gegenüber den Omarchy-Standards geändert habe. Alles andere bringt Omarchy selbst mit.

## Pakete

| Paket | Inhalt |
|---|---|
| `bash` | `.XCompose` (eigene Compose-Kürzel) |
| `git` | Git-Config (Name, Mail, `defaultBranch = main`) |
| `hypr` | Hyprland-Overrides (Bindings, Input/AltGr-Layout, Look) + hyprmoncfg-Monitorprofile |
| `omarchy` | Bar-Layout (`shell.json`), Default-Agent, Diktat-Provider |
| `nvim` | LazyVim-Config (ohne `theme.lua`, den verwaltet Omarchy) |
| `ghostty` | Terminal-Config |
| `lazygit` | lazygit-Config (noch leer, für spätere Anpassungen) |
| `herdr` | herdr-Config |
| `fcitx5` | Eingabemethoden |
| `voxtype` | Diktat (Whisper, Deutsch) |
| `mise` | globale Tool-Versionen |
| `desktop` | Standard-Apps (`mimeapps.list`), Nautilus-Lesezeichen |

## Neuen Rechner einrichten (Linux)

```bash
sudo pacman -S stow
git clone git@github.com:APrasse/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh              # alle Pakete
./install.sh nvim git     # oder nur einzelne
```

Liegen die Dateien schon da (z. B. frische Omarchy-Defaults), meldet Stow einen Konflikt. Dann:

```bash
stow --no-folding --adopt -t ~ <paket>   # übernimmt die vorhandene Datei ins Repo
git checkout .                           # ... und setzt sie auf meinen Stand zurück
```

## Windows (nur nvim)

```powershell
git clone git@github.com:APrasse/dotfiles.git $HOME\dotfiles
New-Item -ItemType SymbolicLink -Path "$env:LOCALAPPDATA\nvim" -Target "$HOME\dotfiles\nvim\.config\nvim"
```

Braucht den Entwicklermodus oder eine Admin-PowerShell. Alternativ `cmd /c mklink /J "%LOCALAPPDATA%\nvim" "%USERPROFILE%\dotfiles\nvim\.config\nvim"`.

## Nicht im Repo (manuell)

- Omarchy-Plugin hyprmoncfg: `git clone https://github.com/crmne/omarchy-hyprmoncfg ~/.config/omarchy/plugins/crmne.hyprmoncfg`
- `~/.config/chromium-flags.conf`: enthält Google-OAuth-Keys für den Chromium-Sync, deshalb nicht öffentlich.
- `~/.config/hypr/hyprmoncfg-monitors.lua`: wird von hyprmoncfg generiert.

## Alltag

Die Dateien in `~/.config` sind Symlinks ins Repo. Änderungen landen also direkt hier:

```bash
cd ~/dotfiles && git add -A && git commit -m "..." && git push
```

Neue Datei aufnehmen: an die passende Stelle im Paket verschieben, dann `./install.sh <paket>`.
