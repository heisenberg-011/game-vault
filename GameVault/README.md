# Game Vault: beginner guide

**Game Vault contains no games.** Add only games you legally own. It is not affiliated with any game publisher. Windows only.
**Windows may say "unknown publisher"**, and some antivirus tools may warn about `Launch.bat` or NW.js, because the launcher is not code-signed. `Launch.bat` is one short line you can read in Notepad. License: free to use, not to modify or redistribute (see LICENSE.txt).

Game Vault is a menu program that lives on your USB drive. You open it, pick a game, press PLAY, and the game starts from the USB.
It needs **NW.js** (a free program that runs this kind of menu) saved on the same USB.

---

## PART A: One-time setup (about 10 minutes)

**Step 1. Make the folders on the USB drive**
Open the USB in File Explorer and create two empty folders named exactly:
`launcher` and `Games`

**Step 2. Download NW.js (needs internet, only this once)**
1. Go to https://nwjs.io/downloads/
2. Pick the **Normal** version for Windows. Your laptop is 64-bit, so choose `win-x64`.
   (If your laptop runs Windows 7 or 8, pick version **0.72.0** instead. Newer ones don't run there.)
3. Right-click the downloaded .zip and choose **Extract All**.
4. You get a folder with a long name like `nwjs-v0.xx-win-x64`. **Rename it to `nwjs`**.
5. Copy that `nwjs` folder onto the USB drive (top level, next to `launcher` and `Games`).

**Step 3. Copy my files onto the USB**
- `Launch.bat` goes in the USB's top level.
- `index.html`, `games.json` and `package.json` go inside the `launcher` folder.

Your USB should now look like this:
```
USB
├── Launch.bat
├── nwjs        (contains nw.exe and lots of other files)
├── launcher    (index.html, games.json, package.json)
└── Games       (empty for now)
```

**Step 4. Start it**
Double-click `Launch.bat`. The menu opens fullscreen. (Esc closes it.)

---

## PART B: Adding your games (the easy way)

1. In the launcher press **N** or click **+ ADD GAME** (top right).
2. Click **BROWSE...** and choose the game's folder on your PC (for example `D:\Games\Sleeping Dogs`).
   Choose the folder that contains the game, not the whole drive.
3. The launcher lists the .exe files it found. Pick the one that starts the game (the first one is usually right).
   If it's not listed, click **OTHER .EXE...** and pick it.
4. Type the title (and genre, year, description if you want).
5. Optional: **COVER...** (portrait picture) and **WALLPAPER...** (wide picture). You can skip these.
6. Click **ADD TO LAUNCHER**. The game folder is copied to the USB's `Games` folder (a progress bar shows it; big games take a while on USB), then the menu reloads with your game selected.
   - Click **STOP** during the copy to cancel. The half-copied folder is deleted automatically.
   - If the folder is already inside the USB's `Games` folder, nothing is copied. It is just added to the menu.

Then select the game and press **Enter** (or click PLAY).

Tip: you may need to run the launcher as administrator, or set the game's own compatibility mode, for some old games. That is a Windows setting on the game's .exe, same as without the launcher.

---

## Controls
Left/Right arrows or mouse wheel: browse. Enter or PLAY: launch. N: add game. E: edit. S: settings. H: hide/show this guide. Delete: remove the selected game. F: fullscreen / windowed (windowed has a title bar you can drag). T: switch dark/light mode. M: sound on/off. R: reload the list. Esc: exit.

## Updates
When you open Game Vault while online, it quietly checks for a newer version. If there is one, an **Update available** banner appears. Click **DETAILS** to see what's new, or **UPDATE NOW**: it downloads the new launcher file, installs it, restarts and shows **Game Vault updated** with the release notes. Your games, collections and settings are never touched.
- Turn the check off in **Settings > Updates**. **CHECK NOW** checks right away.
- If an update ever misbehaves, **Settings > Updates > Restore previous version** goes back.
- Only the launcher file (`index.html`) updates automatically. If a release says to download the full zip, do that once.

## Editing by hand (optional)
`launcher\games.json` is a plain text file you can open in Notepad. Each game has: title, genre, year, description, cover, wallpaper, exe, accent colour.
Remove a game from its three-dots menu (or the Delete key): you can also delete its files from the USB. Or delete its block in the file by hand (mind the commas). Every Add Game saves a copy as `games.backup.json` first, so you can recover from a mistake.
Paths in `exe` are relative to the USB root, so it works whatever drive letter Windows gives the USB.

## Settings, editing and colours
- **Settings** (sliders icon in the top bar, or press **S**): show/hide the controls guide at the bottom, clock, dark/light theme (also the one it starts in), card size, animated glow, accent fade width, sound and volume, what happens after a game starts, the launcher title/subtitle. Everything is saved in `games.json`.
- **Edit or remove a game:** hover a card and click the **three dots** (top right of the card), then Edit or Remove. Keys: **E** edit, **Delete** remove.
  In Edit you can change the title, genre, year, description, cover, wallpaper, accent colour and the game's .exe.
- **Accent colour is automatic:** it is picked from each game's wallpaper (or cover) the first time and saved. The wallpaper fills the right ~60% of the screen and fades into that colour on the left ~40%. To choose a colour yourself, use Edit > Accent colour; press AUTO to go back to automatic. Settings > RE-DETECT recalculates all automatic colours.

## Dark / light mode
The launcher always starts in **dark mode**. Press **T** or click the moon/sun button (top bar) to switch. To make it start in light mode instead, add `"theme": "light"` inside the `settings` block of `games.json`.

## RAM
In `games.json` the `"onLaunch": "close"` setting (default) closes the launcher as soon as the game starts, so all 4 GB is free for the game.
`"minimize"` keeps it asleep in the background and brings it back when the game closes (uses roughly 100 MB or more).

## If something goes wrong
- **Nothing happens on Launch.bat:** check that `nwjs\nw.exe` and `launcher\index.html` exist.
- **Card is greyed, "NOT FOUND ON DRIVE":** the `exe` in games.json doesn't match a real file. Re-add the game or fix the path.
- **Game starts then closes:** try the game's .exe > Properties > Compatibility, or run as administrator.
- **Antivirus complains about NW.js:** add the USB's `nwjs` folder as an exception.
- **Slow copy:** normal for USB sticks. Large games can take many minutes. Keep the window open.
