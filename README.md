# Emerald Mod List Filter

A small UI mod for [Gen1Recomp Deluxe](https://github.com/bryanthaboi/gen1recomp) that opens Pokémon Emerald's in-game **MODS** menu with only the mods enabled for Emerald.

## Features

- **FILTER - ENABLED** is selected when you open the menu. It shows enabled mods that target Emerald.
- **FILTER - ALL** shows the full list of installed mods, so you can find and re-enable a mod.
- The filter only changes which entries appear in the list. Mod settings and **APPLY & RESTART** still work through the built-in manager.

## Requirements

- Gen1Recomp Deluxe and an imported copy of **Pokémon Emerald**. The mod declares **v0.3.78** as its minimum engine version.
- The English build passed headless tests for manifest validation, mod startup and menu navigation using the **v0.3.78** engine files. The original French build was confirmed working in-game on **v0.4.20**.
- The mod uses the `engine_internals` permission to add the filter to the built-in menu. It needs no extra mod or file imports.

## Installation

1. Download the installable ZIP from [Releases](../../releases/latest).
2. In the Gen1Recomp launcher, open **MODS → Import mod .zip** and select the ZIP.
3. Enable **Mod List Filter** for **Emerald**, then launch or restart the game.

If you installed the earlier French build, remove **Filtre des mods** from the launcher before importing this version. Both builds use the same mod ID.

## In-game controls

Open **START → MODS**, then press **A** on the first row to switch between **ENABLED** and **ALL**. When you reopen the manager, it starts in **ENABLED** again.
