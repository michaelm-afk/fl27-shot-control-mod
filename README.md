# Shot Control Mod for SP Football Life 2027

![Game](https://img.shields.io/badge/SP%20Football%20Life%202027-v1.2-blue)
![Sider](https://img.shields.io/badge/Sider-Lua%20module-informational)
![Version](https://img.shields.io/github/v/release/michaelm-afk/fl27-shot-control-mod)
![License](https://img.shields.io/badge/license-MIT-green)

**[▶ Try the aiming demo in your browser](https://michaelm-afk.github.io/fl27-shot-control-mod/)**: drag the stick and see where each Shot Type (Basic / Advanced / Manual) aims.

**Download the ready-to-use ZIP from [Releases](../../releases); the repo alone is not installable (profile table is in the release ZIP).**

Version 1.0.0 · for **SP Football Life 2027 v1.2 only** (`version.ini` = `27.1.2`, `FL_2027.exe` of that version) · Sider Lua module · free

The mod changes how shots are aimed, depending on the in-game **Shot Type** setting
(Basic / Advanced / Manual). Each Shot Type behaves differently:

| Shot Type | What the mod does |
|---|---|
| **Basic** | Aims exactly like **Advanced**, but the **height works the other way round** (see below). |
| **Advanced** | **Unchanged.** Original PES / FL behaviour. |
| **Manual** | Aims sideways like **Advanced**; the **height comes from our Manual profile** (see below). |

The Shot Type is set per user in the game's controller / personal settings, exactly as before.
Nothing else is changed: passing, through balls, crosses, power gauge, player stats, game files
and save files stay untouched.

## Basic: Advanced aiming with the height flipped

In the original **Advanced** setting the left stick chooses the target: sideways picks the corner,
and pushing the stick **towards the opponent's goal lifts the ball**, pulling it back keeps it low.

With this mod, **Basic uses that same Advanced aiming, but turns the height around**:

* stick **towards the opponent's goal** → **low**, driven shot
* stick **back towards your own goal** → **high** shot
* stick **sideways** → **corner**, same as Advanced
* stick **idle** → centre, medium height, same as Advanced

So you aim like in Advanced, but "push forward = keep it down" and "pull back = lift it".

## Manual: Advanced side aim, height from our profile

Manual is **not free aiming** any more. It also uses the Advanced aiming system for the side
(left / centre / right). Only the **height** is replaced by our Manual profile, which reads how far
you move the left stick:

* **Stick idle** while shooting → **high, centre**. No accidental weak low shots.
* **Push towards the goal** → the further you push, the **lower** the shot: 25 % ≈ high, 50 % ≈ half height, fully pushed = low drive.
* **Push sideways** (towards a post) → that **corner**, and the shot **stays high**: fully sideways = top corner.
* **Diagonal forward-sideways** → corner and lower; fully pushed = low corner.
* **Pull back** towards your own goal → high, centre.

In short: *direction = side (as in Advanced), deflection towards goal = height.*
Power still comes from the power gauge. Heights are aim targets: the real ball flight still depends on
power, player skill, body position, pressure and animation.

## Requirements

* SP Football Life 2027 **v1.2** (`version.ini` contains `27.1.2`). On any other version the module stays off.
* Sider as shipped with FL 2027, with `luajit.ext.enabled = 1` in `SiderAddons\sider.ini` (FL default).

## Installation

### Automatic (recommended)

1. Close the game and Sider.
2. Unpack the whole ZIP, best inside your FL 2027 folder (next to `FL_2027.exe`).
3. Double-click **`INSTALL.bat`**. It looks for `FL_2027.exe` in its own folder and up to 4 folders above it
   (so a doubled folder from Windows "Extract All" is fine), otherwise in a few common places on your local disks
   (`X:\`, `X:\Games`, `X:\Spiele`, `Program Files`, Steam libraries; max. 2 levels deep). It always asks you to confirm
   the folder (Y/N, or a number if several are found); if nothing is found you paste the path.
   It backs up `SiderAddons\sider.ini` as `sider.ini.shotcontrol-backup` (never overwrites an existing backup),
   copies the mod files, adds `lua.module = "ShotControlMod.lua"` once and makes sure `luajit.ext.enabled = 1`.
   It stops if the game or Sider is running. Running it twice changes nothing. No admin rights, no downloads,
   nothing outside your FL folder.
4. Start the game. In the settings choose your **Shot Type** (Basic, Advanced or Manual).

### Manual (alternative)

1. Close the game and Sider.
2. Copy the folder `SiderAddons` from this package into your FL 2027 folder (the folder with `FL_2027.exe`) and allow merging. This adds:
   * `SiderAddons\modules\ShotControlMod.lua`
   * `SiderAddons\content\shot-control-mod\` (5 files)
3. Open `SiderAddons\sider.ini` with a text editor and add this line **below** the FL `lua.module = "common\..."` lines:

       lua.module = "ShotControlMod.lua"

4. Start the game. In the settings choose your **Shot Type** (Basic, Advanced or Manual).

Check: the Sider overlay page *Shot Control Mod* shows `Shot Control Mod 1.0.0 - active`.

## In-game screen (Sider overlay)

Open the Sider overlay (Sider's usual key) and switch to the *Shot Control Mod* page. It shows:

```
Shot Control Mod 1.0.0 - active
Your shot setting: Manual (last shot)
  Basic shooting:    ON - aims like Advanced, but shot height is reversed   [F6: on/off]
> Manual shooting:   ON - shot height follows your left stick (default profile)   [F7: on/off]
  Advanced shooting: unchanged (original game)
[F8] turn Basic and Manual changes off (back to original)
```

* **Your shot setting** - the Shot Type you play with (Basic, Advanced or Manual), as the game reported it at your last shot; the matching line is marked with `>`.
  It updates when you take the next shot, not while you are in the game menu. Before your first shot it says *unknown*.
* **F6** - Basic shooting on/off. Off = *OFF - original game*.
* **F7** - Manual shooting on/off. Off = *OFF - original game*.
* **F8** - turn Basic and Manual changes off (back to original).

The keys work while this page is shown. After every game start Basic and Manual are *ON*. Manual always reads the shot height directly from your left stick.

If the mod cannot run, the page says **NOT ACTIVE** and why, for example
*NOT ACTIVE - game version not supported (needs SP Football Life 2027 v1.2)*. The game then simply runs with its original shooting.

## Uninstall

Double-click **`UNINSTALL.bat`**: it removes the `sider.ini` line and the mod files and keeps your backup.

By hand: remove the `lua.module = "ShotControlMod.lua"` line (or put `;` in front of it) and delete
`SiderAddons\modules\ShotControlMod.lua` and `SiderAddons\content\shot-control-mod`.
Setting the text in `content\shot-control-mod\load-test.txt` to `0` also switches the mod off.

## Compatibility

* Works next to gameplay mods that only change data files (dt18 / `constant_*.bin` / team or player data): this mod does not touch any game file. Their shot physics (power, error, ball flight) still apply.
* **Refuses to start** (and leaves the game unchanged) if the EXE is not the FL 2027 v1.2 `FL_2027.exe` (e.g. mods that replace the EXE), or if another mod already patched the same aiming code. The reason is written to `sider.log`.
* Other Lua shooting modules in big gameplay packs may change the same shots. Use one shooting mod at a time if results feel odd.

## Troubleshooting

| Sider overlay says | What to do |
|---|---|
| `Shot Control Mod 1.0.0 - active` | Everything is fine. |
| `NOT ACTIVE - game version not supported (needs SP Football Life 2027 v1.2)` | Update FL to v1.2 or use the original v1.2 `FL_2027.exe`. If you are on v1.2, another shot mod may already be loaded: remove it from `sider.ini`. |
| `NOT ACTIVE - another mod already changes the same shot code` | Use only one shooting mod: remove the other one from `sider.ini`. |
| `NOT ACTIVE - mod files missing or damaged (run INSTALL.bat again)` | Run `INSTALL.bat` again. |
| `NOT ACTIVE - switched off in load-test.txt` | Put `1` into `content\shot-control-mod\load-test.txt`. |
| `NOT ACTIVE - Sider LuaJIT extensions are off` | Set `luajit.ext.enabled = 1` in `sider.ini` (INSTALL.bat does this). |
| `Your shot setting: unknown` | Normal before your first shot in a match. If it stays *unknown* after shots, the mod still works; only this display line is not available. |
| no *Shot Control Mod* page at all | The `lua.module = "ShotControlMod.lua"` line is missing in `sider.ini`. |

For bug reports: `SiderAddons\sider.log` lines starting with `ShotControlMod:` help. Technical details on the overlay page
appear only if you add `"debug": true` to `content\shot-control-mod\profile.json` (default: off).

## Known issues

* Only SP Football Life 2027 **v1.2** is supported. Other versions show *NOT ACTIVE* and play with the original shooting.
* Only one shooting mod can be active. If another Sider module already changes the same shot code, this mod stays *NOT ACTIVE*.
* The keys F6, F7 and F8 only work while the *Shot Control Mod* overlay page is shown.
* Heights are aim targets. Real ball flight still depends on power, player stats, body position and animation.
* Some virus scanners are suspicious of `.bat` files that call PowerShell. `INSTALL.bat` only edits `SiderAddons\sider.ini` inside your FL folder; you can always install by hand (see *Manual (alternative)*).

## Credits

Made by michaelm-afk. Developed with Claude Code (Anthropic).
Thanks to the SP Football Life team and to juce for Sider.

## License

MIT License – free to use, modify and share; please credit michaelm-afk and link the original download. Full text: [LICENSE](LICENSE).

Requires SP Football Life 2027 v1.2 and Sider.

This repository and the release ZIP contain **no files from Konami, eFootball PES 2021 or SP Football Life**.
SP Football Life, eFootball PES 2021 and Konami names and marks belong to their respective owners.
