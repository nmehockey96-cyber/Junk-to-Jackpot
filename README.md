# Roblox-gmae-1

A Roblox game, written in code files and synced into Roblox Studio with [Rojo](https://rojo.space).

You write scripts here in VS Code. Rojo copies them into Studio live while you work.
Everything else (maps, parts, UI layout) you still build in Studio as usual.

## What's in here

| Folder | Where it shows up in Studio | What goes there |
| --- | --- | --- |
| `src/server` | ServerScriptService > Server | Game rules: scores, damage, saving data |
| `src/client` | StarterPlayer > StarterPlayerScripts > Client | What each player sees and controls |
| `src/shared` | ReplicatedStorage > Shared | Code both sides use |

File name endings matter:

- `Name.server.luau` becomes a **Script** (runs on the server)
- `Name.client.luau` becomes a **LocalScript** (runs on the player's device)
- `Name.luau` becomes a **ModuleScript** (code other scripts `require`)

Other files:

- `default.project.json` tells Rojo which folder goes where in Studio.
- `rokit.toml` pins the Rojo version, so your setup matches this project.

## One-time setup (Windows)

You need: [Roblox Studio](https://create.roblox.com/), [Git](https://git-scm.com/download/win),
and [VS Code](https://code.visualstudio.com/).

1. **Get the code onto your computer.** Open a terminal (PowerShell) and run:

   ```powershell
   cd $HOME\Documents
   git clone https://github.com/nmehockey96-cyber/Roblox-gmae-1.git
   cd Roblox-gmae-1
   ```

2. **Install Rokit** (it installs Rojo for you, at the right version).
   - Go to the [Rokit releases page](https://github.com/rojo-rbx/rokit/releases/latest)
     and download the file ending in `windows-x86_64.zip`.
   - Unzip it, then in PowerShell, inside the unzipped folder, run `.\rokit.exe self-install`.
   - **Close and reopen PowerShell**, then `cd` back into the project folder.

3. **Install Rojo** (the version listed in `rokit.toml`):

   ```powershell
   rokit install
   rojo --version
   ```

   You should see `Rojo 7.8.1`.

4. **Install the Rojo plugin in Studio.** Close Studio first, then run:

   ```powershell
   rojo plugin install
   ```

   Open Studio again. A **Rojo** button now appears in the Plugins tab.

5. **Set up VS Code.** Open the project folder in VS Code (`code .`).
   It will offer to install the recommended extensions (Rojo, Luau Language Server, StyLua).
   Click **Install**. These give you autocomplete and error checking for Roblox code.

## Every time you work on the game

1. In PowerShell, in the project folder, start Rojo:

   ```powershell
   rojo serve
   ```

   Leave this window open.

2. In Studio, open your place (or a new Baseplate), go to **Plugins > Rojo**, and click **Connect**.

3. Edit files in `src/` in VS Code and save. The change appears in Studio right away.

4. Press **Play** in Studio. In the **Output** window you should see:

   ```
   Hello, server!
   Hello, YourName! (from the server)
   Hello, YourName! (from your client)
   ```

5. Save your progress to GitHub:

   ```powershell
   git add .
   git commit -m "Describe what you changed"
   git push
   ```

## Tips

- Change code **in VS Code**, not in Studio. Rojo overwrites scripts in synced folders.
- Parts, maps and UI you build in Studio are saved in your Studio place file, not here.
  Publish your place from Studio (**File > Publish to Roblox**) to keep them safe.
- If Studio says it can't connect, check that `rojo serve` is still running.
