<div align="center">

# Redshift Reverie — 暮霞思偶

A warm dusk light theme for [Omarchy Linux](https://omarchy.org/) 4.6, with a pensive robot by an alien river. It includes an animated wallpaper, a zoom intro, a [Ghostty](https://ghostty.org/) theme, and a pixel-art [Fastfetch](https://github.com/fastfetch-cli/fastfetch) layout.

[![Listed on Omarchy Theme Marketplace](https://themes.omarchy.org/badge-logo.svg)](https://themes.omarchy.org/themes/redshift-reverie)

[![Omarchy 4.6](https://img.shields.io/badge/Omarchy-4.6-B12126?style=flat-square&labelColor=EED9CA)](https://omarchy.org/)
[![Light theme](https://img.shields.io/badge/Mode-Dusk%20Light-9A4824?style=flat-square&labelColor=EED9CA)](#color-palette)
[![WCAG 2.1 checked](https://img.shields.io/badge/WCAG%202.1-AAA%20text-45528A?style=flat-square&labelColor=EED9CA)](#color-palette)
[![Ghostty theme](https://img.shields.io/badge/Ghostty-Theme-29677A?style=flat-square&labelColor=EED9CA)](#ghostty-theme)
[![Fastfetch layout](https://img.shields.io/badge/Fastfetch-Pixel%20Art-7F4A7D?style=flat-square&labelColor=EED9CA)](#fastfetch-layout)
[![Animated wallpaper](https://img.shields.io/badge/Wallpaper-Animated%20Loop-9A4824?style=flat-square&labelColor=EED9CA)](#animated-wallpaper)
[![Zoom intro](https://img.shields.io/badge/Intro-60%20fps%20Zoom-376949?style=flat-square&labelColor=EED9CA)](#zoom-intro)
[![MIT License](https://img.shields.io/badge/License-MIT-635468?style=flat-square&labelColor=EED9CA)](LICENSE)

</div>

![Redshift Reverie on a live Omarchy desktop with Neovim, Fastfetch, and btop](preview.png)

## The survey unit

Across a wide river on an unnamed world, ancient spires stand quiet behind wind-carved stone arches. A small survey unit made of weathered slate iron sits on a smooth boulder along the east bank. Its relay orders ended years ago, yet its twin antennas still catch faint static from the ringed moon overhead. Each evening, when the low sun turns the clouds coral and peach, the unit rests one metal hand against its chin. Its red visor glows against the cooling air as it watches golden light drift across the water. No telemetry logs run now, and no shuttle waits beyond the ridge. The unit simply stays by the shore and thinks until the river goes dark.

## Gallery

| Ghostty, Neovim, ANSI swatches, and btop | Tiled workflow with Omarchy menu and notification |
|---|---|
| ![Ghostty coding workspace](screenshots/ghostty-coding.png) | ![Tiled workflow with Omarchy menu](screenshots/workflow-tiled.png) |

### Animated wallpaper

The robot blinks, looks up at the sky, and takes its hand off its chin. Then it returns to its first pose. The loop is 8 seconds long and has no sound. It starts and ends on the wallpaper. You can [turn it off or on](#turn-the-animated-wallpaper-on-or-off) with one command.

![Animated wallpaper preview](screenshots/loop-preview.webp)

### Zoom intro preview

The intro starts at 1.12x and eases out for 5 seconds. The robot keeps its place on screen. The last frame matches the wallpaper.

![Zoom intro preview](screenshots/zoom-preview.webp)

### Palette card

![Redshift Reverie palette card](screenshots/palette-card.png)

## Turn the animated wallpaper on or off

Copy one of these commands into a terminal. You do not need to download anything first.

**Off** (show the still wallpaper):

```bash
curl -fsSL https://raw.githubusercontent.com/hexawulf/omarchy-theme-extras/main/loop.sh | bash -s off
```

**On** (play the animated wallpaper again):

```bash
curl -fsSL https://raw.githubusercontent.com/hexawulf/omarchy-theme-extras/main/loop.sh | bash -s on
```

The switch works for every Omarchy theme with an animated wallpaper. It stays set after a restart, a theme change, or a theme update. The intro still plays once.

**Power use:** The animated wallpaper plays all the time, like the ones in the stock Omarchy themes. It stops behind a fullscreen window. On a desktop with a GeForce RTX 2080 Ti, the graphics card used about 90 W with the animation and about 50 W with the still wallpaper. Other graphics cards can differ. The [Omarchy manual](https://github.com/omacom/omarchy/blob/HEAD/manual/40-backgrounds.md) says that laptops on battery show the still wallpaper.

## Color palette

The hues come from color samples of the wallpaper. Their lightness and chroma follow OKLCH steps that meet the contrast limits. The canvas is a tinted peach mist, so the screen has no pure white areas.

Body text reaches 11.83:1 on the canvas, which passes WCAG 2.1 AAA. Selected text reaches 11.63:1 on its selection color. The normal ANSI colors pass AA (4.5:1) on the canvas and on the top bar. The bright ANSI colors pass 3:1.

### Surfaces, text, and borders

| Token | Use | Hex | OKLCH | On canvas | On bar | Artwork source |
|---|---|---|---|---|---|---|
| `background` | Main canvas | `#F5E8DB` | `oklch(0.938 0.0224 67.5)` | 1.00:1 | 1.13:1 | Mid-sky haze above the horizon |
| `lighter_background` | Cards and tooltips | `#FCF4EC` | `oklch(0.971 0.0137 67.7)` | 1.11:1 | 1.25:1 | Pale rim of the setting sun |
| `dark_background` | Top bar and inactive panels | `#EED9CA` | `oklch(0.898 0.0309 57.9)` | 1.13:1 | 1.00:1 | Peach haze near the ridge line |
| `darker_background` | Tracks and pressed controls | `#E5CAB8` | `oklch(0.857 0.0392 55.8)` | 1.30:1 | 1.14:1 | Warm river reflection |
| `selection` | Selected text and rows | `#BBDDE2` | `oklch(0.875 0.0365 207.3)` | 1.20:1 | 1.06:1 | Pale cerulean zenith |
| `selection_foreground` | Text on a selection | `#1D1C2A` | `oklch(0.234 0.0268 287.4)` | 13.94:1 | 12.31:1 | Dark outline of the robot |
| `foreground` | Body text | `#2A2939` | `oklch(0.289 0.0290 287.3)` | 11.83:1 | 10.45:1 | Shadow side of the slate-iron chassis |
| `bright_foreground` | Strong text | `#191824` | `oklch(0.216 0.0234 288.1)` | 14.57:1 | 12.87:1 | Deepest joint shadow |
| `light_foreground` | Secondary text | `#4A4458` | `oklch(0.401 0.0340 298.6)` | 7.72:1 | 6.82:1 | Boulder shadow |
| `muted` | Comments and dim labels | `#635468` | `oklch(0.468 0.0368 317.6)` | 5.82:1 | 5.14:1 | Mauve stone arch in shade |
| `accent` | Focus, cursor, and icons | `#B12126` | `oklch(0.495 0.1790 25.4)` | 5.60:1 | 4.95:1 | Glowing visor and chest light |
| active border, start | Focused window | `#B12126` | `oklch(0.495 0.1790 25.4)` | 5.60:1 | 4.95:1 | Visor crimson |
| active border, end | Focused window | `#73A5B1` | `oklch(0.691 0.0559 214.3)` | 2.25:1 | 1.99:1 | Dusty cerulean sky |
| inactive border | Other windows | `#9E98AC` | `oklch(0.691 0.0297 299.3)` | 2.31:1 | 2.04:1 | Slate-indigo haze |

### Terminal colors

| Slot | Name | Hex | OKLCH | On canvas | On bar | Artwork source |
|---|---|---|---|---|---|---|
| `1` | Red | `#B12126` | `oklch(0.495 0.1790 25.4)` | 5.60:1 | 4.95:1 | Visor crimson |
| `2` | Green | `#376949` | `oklch(0.476 0.0755 154.3)` | 5.32:1 | 4.70:1 | Sage teal of the bank |
| `3` | Yellow | `#805A07` | `oklch(0.495 0.1003 79.2)` | 5.16:1 | 4.56:1 | Sunlit ochre |
| `4` | Blue | `#45528A` | `oklch(0.454 0.0929 272.4)` | 6.17:1 | 5.45:1 | Slate indigo of the boulders |
| `5` | Magenta | `#7F4A7D` | `oklch(0.490 0.1012 328.3)` | 5.49:1 | 4.85:1 | Twilight mauve of the clouds and flowers |
| `6` | Cyan | `#29677A` | `oklch(0.482 0.0697 221.3)` | 5.26:1 | 4.65:1 | Dusty cerulean sky |
| `8` | Bright black | `#635468` | `oklch(0.468 0.0368 317.6)` | 5.82:1 | 5.14:1 | Mauve stone in shade |
| `9` | Bright red | `#D53736` | `oklch(0.579 0.1951 26.0)` | 3.94:1 | 3.48:1 | Visor crimson |
| `10` | Bright green | `#47845C` | `oklch(0.561 0.0894 153.7)` | 3.69:1 | 3.26:1 | Sage teal of the bank |
| `11` | Bright yellow | `#A07213` | `oklch(0.584 0.1158 79.0)` | 3.55:1 | 3.14:1 | Sunlit ochre |
| `12` | Bright blue | `#5C6DAF` | `oklch(0.551 0.1049 271.6)` | 4.09:1 | 3.62:1 | Slate indigo of the boulders |
| `13` | Bright magenta | `#9E609D` | `oklch(0.579 0.1152 327.5)` | 3.78:1 | 3.34:1 | Twilight mauve of the clouds and flowers |
| `14` | Bright cyan | `#37829A` | `oklch(0.570 0.0819 222.2)` | 3.62:1 | 3.20:1 | Dusty cerulean sky |
| `orange` | Orange | `#9A4824` | `oklch(0.500 0.1203 42.7)` | 5.25:1 | 4.63:1 | Terracotta reeds |
| `brown` | Brown | `#6D4D3E` | `oklch(0.451 0.0497 46.1)` | 6.27:1 | 5.54:1 | Canyon umber of the shore |

In the Ghostty theme, slot `0` is the body text color `#2A2939`. Slots `7` and `15` are the pale surface colors `#E5CAB8` and `#FCF4EC`.

## Install

### Omarchy Marketplace

Copy the install command from the theme page on the [Omarchy Theme Marketplace](https://themes.omarchy.org/). You can also open **Install > Style > Theme** in the Omarchy menu and paste the repository address.

```bash
omarchy theme install https://github.com/hexawulf/omarchy-redshift-reverie-theme
```

### Direct Git URL

```bash
omarchy-theme-install https://github.com/hexawulf/omarchy-redshift-reverie-theme
```

Both commands also apply the theme. To select it again later, run `omarchy theme set redshift-reverie`.

### Marketplace installs and the extras

A Marketplace install checks out the theme files only. These are `colors.toml`, `light.mode`, `backgrounds/`, `preview.png`, `README.md`, and `LICENSE`. The theme is complete with these files, because Omarchy builds the app colors from `colors.toml`.

The Ghostty theme and the Fastfetch layout stay in `extras/` on GitHub. The scripts that install them are in a separate repository, [omarchy-theme-extras](https://github.com/hexawulf/omarchy-theme-extras). They also work after a Marketplace install, because they download the files that are missing.

## Extras

Get the scripts first:

```bash
git clone https://github.com/hexawulf/omarchy-theme-extras.git
cd omarchy-theme-extras
```

Each script has a `--dry-run` option that changes nothing.

### Ghostty theme

The script copies the Ghostty theme and adds an Omarchy hook. The hook selects the matching Ghostty theme each time you switch themes. The script makes a backup before it edits an existing file.

```bash
./ghostty-theme.sh install redshift-reverie --dry-run
./ghostty-theme.sh install redshift-reverie
```

You can also use the theme without Omarchy. Clone this repository and copy the file:

```bash
git clone https://github.com/hexawulf/omarchy-redshift-reverie-theme
mkdir -p ~/.config/ghostty/themes
cp "omarchy-redshift-reverie-theme/extras/ghostty/Redshift Reverie" ~/.config/ghostty/themes/
```

Then add this line to `~/.config/ghostty/config`:

```ini
theme = Redshift Reverie
```

### Fastfetch layout

The layout shows the robot as 36x32 pixel art. It needs a Nerd Font and a terminal with true color.

```bash
./fastfetch-theme.sh install redshift-reverie --dry-run
./fastfetch-theme.sh install redshift-reverie
```

The script keeps your current config as `default.jsonc`. The hook uses that file again when you switch to another theme.

#### Compact layout for small screens

The compact layout needs only 61 columns and 18 rows. It fits half of a 1366x768 laptop screen.

![Redshift Reverie compact Fastfetch layout](screenshots/fastfetch-compact.png)

```bash
./fastfetch-theme.sh install redshift-reverie --compact
```

To go back to the full layout, run the same command without `--compact`.

### Zoom intro

You do not need to install the intro. Omarchy plays `backgrounds/intros/01-redshift-reverie.mp4` at login and when you select the theme.

To render the intro at another size, use `render-intro.sh`. It needs `ffmpeg`. This example replaces the installed video with a 4K version:

```bash
./render-intro.sh redshift-reverie --res 3840x2160
```

To disable all Omarchy intros, run `omarchy theme bg intro disable`.

### Remove the extras

```bash
./ghostty-theme.sh uninstall redshift-reverie
./fastfetch-theme.sh uninstall redshift-reverie
```

## Files

| Path | Content |
|---|---|
| `colors.toml` | Full palette. Omarchy builds the app colors from it |
| `light.mode` | Marks the theme as light |
| `shell.toml` | Colors for the bar, menus, notifications, and lock screen |
| `btop.theme` | Colors for btop |
| `chromium.theme` | Window color for Chromium |
| `backgrounds/01-redshift-reverie.jpeg` | Wallpaper, 2720x1530 |
| `backgrounds/intros/01-redshift-reverie.mp4` | Zoom intro, 2560x1440, 60 fps, 5 seconds |
| `backgrounds/loops/01-redshift-reverie.mp4` | Animated wallpaper, 2560x1440, 24 fps, 8 seconds |
| `extras/` | Ghostty theme and Fastfetch layout (full and compact) |
| `screenshots/` | Desktop, coding, workflow, palette card, and video previews |

## Credits and license

Artwork: `暮霞思偶 / Redshift Reverie` (`backgrounds/01-redshift-reverie.jpeg`).

Google Veo 3.1 made the animated loop from this wallpaper. Real-ESRGAN enlarged it to 2560x1440.

Created by **0xWulf** (`dev@0xwulf.dev`) for [Omarchy Linux](https://omarchy.org/) and [Ghostty](https://ghostty.org/). Licensed under the [MIT License](LICENSE).
