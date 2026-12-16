# Game Vault

A free, offline, console-style launcher for the PC games on your USB drive or SSD. Open it, pick a game on a glass-style carousel, press **PLAY**. Windows only.

**Download:** go to the [Game vault website]( https://heisenberg-011.github.io/game-vault/) and download the newest `GameVault` zip.

**Game Vault contains no games.** Add only games you legally own. It is not affiliated with any game publisher.
**Windows may say "unknown publisher"**, and some antivirus tools may warn about `Launch.bat` or NW.js, because the launcher is not code-signed. `Launch.bat` is one short line you can read in Notepad.
License: free to use, not to modify or redistribute (see LICENSE.txt).

---

## Quick start (about 5 minutes)

1. Download the zip from the Releases page and **Extract All** to your USB drive or SSD (or any folder). Format the drive as **NTFS** if you will add big games.
2. You should now have this:
   ```
   GameVault
   ├── Launch.bat
   ├── nwjs        (the engine, contains nw.exe and many other files)
   ├── launcher    (index.html, games.json, package.json, assets)
   └── Games       (your games go here)
   ```
3. Double-click **Launch.bat**. The menu opens fullscreen. (Esc closes it.) 
Create a shortcut of the launch.bat and drag or copy that to desk to and rename it as u wish and edit the icon if needed.
4. Add your first game (see below), then press **PLAY**.

**If your zip has no `nwjs` folder:** download NW.js (free) from https://nwjs.io/downloads/ , choose the **Normal** build for Windows `win-x64`, extract it, **rename the folder to `nwjs`** and put it next to `Launch.bat`. (On Windows 7 or 8 choose version **0.72.0**. Newer ones don't run there.)

---

## Adding your games

1. In the launcher press **N** or click **+ ADD GAME** (top right).
2. Click **BROWSE...** and choose the game's folder on your PC (for example `D:\Games\Sleeping Dogs`). Choose the folder that contains the game, not the whole drive.
3. The launcher lists the .exe files it found. Pick the one that starts the game (the first one is usually right). If it's not listed, click **OTHER .EXE...** and pick it.
4. Type the title (and genre, year, description if you want).
5.  **COVER...** (portrait picture) and **WALLPAPER...** (wide picture). (You should manually get the cover and wallpaper you like from the internet and set them.)
6. Click **ADD TO LAUNCHER**. The game folder is copied to the drive's `Games` folder (a progress bar shows it; big games take a while), then the menu reloads with your game selected.If downloading a game directly select the games folder of the gamevault as the destination for the game(then go to the game vault and select the folder you downloaded now nothing will copy just the game will be added to the menu.)
7.   - Click **STOP** during the copy to cancel. The half-copied folder is deleted automatically.
   - If the folder is already inside the drive's `Games` folder, nothing is copied. It is just added to the menu.

Then select the game and press **Enter** (or click PLAY).

Tip: some old games need to run as administrator or in a Windows compatibility mode. That is a Windows setting on the game's .exe, same as without the launcher.

---

## Controls
Left/Right arrows or mouse wheel: browse. Enter or PLAY: launch. N: add game. E: edit. S: settings. H: hide/show the controls guide. Delete: remove the selected game. F: fullscreen / windowed (windowed has a title bar you can drag). T: switch dark/light mode. M: sound on/off. R: reload the list. Esc: exit.

## Editing and removing games
Hover a card and click the **three dots** (top right of the card), then **Edit** or **Remove**. Keys: **E** edit, **Delete** remove. In Edit you can change the title, genre, year, description, cover, wallpaper, accent colour and the game's .exe. When you remove a game you can also choose to delete its files from the drive.

## Settings
Press **S** or click the sliders icon in the top bar: show/hide the controls guide and clock, dark/light theme (also the one it starts in), card size, animated glow, accent fade width, sound and volume, what happens after a game starts, the launcher title/subtitle, and updates. Everything is saved in `launcher\games.json`.

## Accent colours
Each game's colour is picked automatically from its wallpaper (or cover) the first time and saved. The wallpaper fills the right part of the screen and fades into that colour on the left. To choose a colour yourself use Edit > Accent colour; press AUTO to go back to automatic. Settings > RE-DETECT recalculates all automatic colours.

## Dark / light mode
The launcher starts in **dark mode** by default. Press **T** or click the moon/sun button (top bar) to switch. Choosing a theme in **Settings** also makes it the mode the launcher opens in.

## Updates
When you open Game Vault while online, it quietly checks for a newer version. If there is one, an **Update available** banner appears. Click **DETAILS** to see what's new, or **UPDATE NOW**: it downloads the new launcher file, installs it, restarts and shows **Game Vault updated** with the release notes. Your games and settings are never touched.
- Turn the check off in **Settings > Updates**. **CHECK NOW** checks right away.
- If an update ever misbehaves, **Settings > Updates > Restore previous version** goes back.
- Only the launcher file (`index.html`) updates automatically. If a release says to download the full zip, do that once.

## Editing by hand (optional)
`launcher\games.json` is a plain text file you can open in Notepad. Each game has: title, genre, year, description, cover, wallpaper, exe, accent colour. Every change saves a copy as `games.backup.json` first, so you can recover from a mistake. Paths in `exe` are relative to the drive, so it works whatever drive letter Windows gives it.

## RAM
In `games.json` the `"onLaunch": "close"` setting (default) closes the launcher as soon as the game starts, so all the RAM is free for the game. `"minimize"` keeps it asleep in the background and brings it back when the game closes (uses roughly 100 MB or more).

## If something goes wrong
- **Nothing happens on Launch.bat:** run `Launch-debug.bat` and read what it says. Check that `nwjs\nw.exe` and `launcher\index.html` exist. If a hidden copy is stuck, open Command Prompt and run `taskkill /f /im nw.exe`, then try again.
- **Card is greyed, "NOT FOUND ON DRIVE":** the `exe` in games.json doesn't match a real file. Re-add the game or fix the path.
- **Game starts then closes:** try the game's .exe > Properties > Compatibility, or run as administrator. Some games also need DirectX or Visual C++ runtimes installed.
- **Antivirus complains about NW.js:** add the `nwjs` folder as an exception.
- **Slow copy:** normal for USB sticks. Large games can take many minutes. Keep the window open.
- **Launcher problems:** send the file `launcher\vault.log` when asking for help.

