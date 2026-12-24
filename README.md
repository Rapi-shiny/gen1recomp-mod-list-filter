# Mod List Filter for Ruby, Sapphire and Emerald

A small UI mod for [Gen1Recomp Deluxe](https://github.com/bryanthaboi/gen1recomp) that opens the in-game **MODS** menu with only the mods enabled for the running game. It supports **Pokémon Ruby, Sapphire and Emerald**.

## Features

- **FILTER - ENABLED** is selected when you open the menu. It shows enabled mods that target the game you're playing.
- **FILTER - ALL** shows the full list of installed mods, so you can find and re-enable a mod.
- The filter only changes which entries appear in the list. Mod settings and **APPLY & RESTART** still work through the built-in manager.

## Requirements

- Gen1Recomp Deluxe **v0.3.78** or newer and an imported copy of **Pokémon Ruby, Sapphire or Emerald**.
- v1.1.0 passed headless tests for all three games using the v0.3.78 and v0.4.20 engine code. The previous version was tested in-game on Emerald with v0.4.20.
- The mod uses the `engine_internals` permission to add the filter to the built-in menu. It needs no extra mod or file imports.

## Installation

1. Download the installable ZIP from [Releases](../../releases/latest).
2. In the Gen1Recomp launcher, open **MODS → Import mod .zip** and select the ZIP.
3. Enable **Mod List Filter** for **Ruby**, **Sapphire** or **Emerald**, then launch or restart the game.

### Updating from the launcher

If you have v1.1.0 or earlier, remove that copy and import v1.1.1 or later once. The older packages do not contain the GitHub repository information needed by the updater.

After that, open **MODS → Check for updates** in the launcher and choose **Update** for **Mod List Filter** when a newer release is available.

## In-game controls

Open **START → MODS**, then press **A** on the first row to switch between **ENABLED** and **ALL**. When you reopen the manager, it starts in **ENABLED** again.

## Publishing a release

Bump the version in `manifest.json`, then run **Actions → Publish mod release** on `main`. The workflow publishes a versioned release with the installable ZIP attached, so the launcher's updater can find it.
