# SketchyBar Config

Moderne, kompakte SketchyBar-Konfiguration mit Nord-Farbschema und Pill-Design.

## Features

- Pill-förmiges Design mit farbigen Borders
- Nord Aurora Farbpalette
- Regenbogen-Farben für Spaces (1-10)
- Dynamische Battery-Farben je nach Ladestand
- Kompaktes Layout (32px Höhe)

## Installation

```bash
# SketchyBar installieren
brew install sketchybar

# Hack Nerd Font installieren
brew install --cask font-hack-nerd-font

# Config kopieren
mkdir -p ~/.config/sketchybar
cp -r * ~/.config/sketchybar/

# SketchyBar starten
brew services start sketchybar
```

## Layout

```
[1 2 3 4 5...] [App]          [Uhr]          [Vol] [Bat]
    Links       Links         Center          Rechts
```

## Abhängigkeiten

- [SketchyBar](https://github.com/FelixKratz/SketchyBar)
- [Hack Nerd Font](https://www.nerdfonts.com/)
- Optional: [yabai](https://github.com/koekeishiya/yabai) für Space-Klicks
