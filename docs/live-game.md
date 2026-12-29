# The live game

The live game is EU4 itself, started by Etch from a private copy with the
edited mod's playset and played by the user; each **saved** file of the
playset is reloaded into the game's own window, with its real data. It replaces
Etch 1.x's game host (ADR 0005). What it does was decided in etch#157 and
corrected by the live checks in [live-game-checks.md](live-game-checks.md);
[section 6 of the v2 specification](spec/v2.md#6-live-game) is the
requirement. This page says how it is built. The code is in
`packages/extension/src/live-game/` and the plugin in `plugin/`.

| Module | What it does |
| --- | --- |
| `install.ts` | the private install: junction copy, pinned builds, private profile, the player's settings |
| `saves.ts` | the player's settings and saves: copy, ironman detection, the newest save |
| `process.ts` | one game process: lock, start, identity checks, handshake, adoption, stop |
| `pipe.ts` | the session pipe's client, protocol 2 ([plugin-protocol.md](plugin-protocol.md)) |
| `watchdog.ts` | the hang check, the crash limit, the restart queue |
| `policy.ts` | the reload policy: what a saved file makes the game do |
| `error-log.ts` | `error.log`: new lines, collapsed repeats, textures drawn missing |
| `live-game.ts` | `LiveGame`, the owner: start, stop, reloads, planned restarts, crashes |
| `pick.ts` | what a pick opens: the winning file, the line, templates and sprites; **Override in my mod** |
| `pick-mode.ts` | pick mode in VS Code: the toggle, the key setting, opening a pick, read-only files |
| `run-script.ts` | Run selection: the script file, the trigger's answer, the errors on the selection, the block at the cursor, the Run marks |
| `run-selection.ts` | Run selection in VS Code: the three commands, Problems, the notices |
| `index.ts` | the commands, the status bar item, the save and texture watchers |
| `windows.ts` | the Win32 helper: identities, verified stops, child processes, `eu4.exe` processes |

## The private install

The private install is 1.x's game host install, renamed (its layout, checks
before every start, removal and limits are in
[game-host.md](game-host.md): Layout without `overlay/`, Before every start,
Removal, What the install never does). It lives in the extension's global
storage under `private-install/`, with the record `etch-private-install.json`.
2.0.0's first activation removes a 1.x `game-host/` install through the same
removal, with one notice, unless a 1.x window still runs its game host (the
lock file keeps its 1.x name, `game-host.lock`, so that the two exclude each
other).

It holds the pinned builds of Anvil (with `anvil-game`), Bellows, Tongs and
Etch's plugin ([pins/README.md](../pins/README.md)); their hashes are checked
before every start, and nothing else stays in `anvil/plugins/`. From Anvil 1.29
the core and Anvil's own plugins are in `anvil/versions/<version>/`: only the
pinned version stays there, and the install writes `anvil/versions/current.toml`
with its name, so Anvil's loader never starts one an earlier Etch installed.

- **Tongs** is loaded for its in-process services only: `tongs.ui` and, from
  Tongs 0.24.0, `tongs.navigation` ("Reopening the view"). Before every
  start the install removes `anvil/data/tongs/settings.toml`, and the game's
  environment drops `ANVIL_TONGS_*`, so Tongs keeps its defaults: no pipe, no
  input, no game calls. Etch's plugin declares a hard dependency on it, which
  puts the plugin in Anvil's main phase.
- **Bellows'** negative file cache may stay on: it stops at the game's
  readiness, and nothing seen after the start depends on it (H9).

## Start

**Etch: Start the Live Game** (or the preview's button) starts it with the
preview's playset. A start:

1. **Is refused while the player's own game runs:** any `eu4.exe` whose image
   is the player's game folder's. The live game counts as the player's Steam
   session (H11), so the player's game must be closed first.
2. **Asks once for confirmation** (recorded in the global state): the game
   runs in the foreground, takes the player's settings at every start, plays
   copies of their saves in its own profile, writes nothing back, and counts as
   their EU4 session for Steam. When the player's autosave is off, it says that
   the live game autosaves monthly.
3. **Asks where to start:** **Continue** (the newest save of the private
   `save games/`), **Main menu**, then the player's saves, newest first. A
   chosen save is copied into the private `save games/` (a private save of the
   same name that differs is never overwritten: `-2` is added). Ironman saves
   show with a lock and the reason, and are not copied: an `EU4bin` save, or a
   text save (plain or zipped `meta`) that says `ironman=yes`.
4. **Prepares the install** and copies the player's `settings.txt` and
   `pdx_settings.txt` into the private profile, byte for byte, except that
   `autosave="NEVER"` becomes `"MONTHLY"`. Changes made in the live game do not
   last. A player without settings gets a borderless window at the monitor's
   size.
5. **Starts `eu4.exe`** from the install with `-continue=<save>` (when a save
   was chosen) and `-userdir=<private profile>/`, `ETCH_HOST_SESSION`,
   `SteamAppId` and `SteamGameId`. The lock records the game's identity; the
   plugin's `hello` must name the same PID and creation time. The game reaches
   its main menu when `anvil-game.ready` is published; a start to the main menu
   is ready then, a start from a save once the save is loaded (step 6). The
   plugin's pipe must come up within
   120 s (it does in about 0.3 s); after that the start has no time limit:
   Etch waits as long as the process lives and the plugin answers pings, logs
   the progress every 30 s, and after 2 minutes offers **Stop** in a notice (the
   status bar item stops it throughout). A cold first start of the Anbennar
   playset took over two minutes in the 2.0.0 trial.
6. **After a start from a save** (and every restart), in any playset, waits
   until the save is loaded (a game session in the plugin's ping) before the
   live game is ready, and answers the game's achievements notice on the way:
   "Achievements can no longer be earned" holds the load at the main menu in
   any playset that turns achievements off (any mod with gameplay files,
   Anbennar). The plugin's `confirm` knows it by the title of the
   `DefaultConfirm` window, in the game's four languages, as Tongs 0.37 does,
   and posts Enter on it (H7, etch#596). The status bar says **Live game
   starting** throughout, and the ready notice's time counts the load. Another
   confirm window open for 2 s ends the wait: the game is ready at the main
   menu, and a warning quotes its title so that the player answers it. So does
   a save that is not loaded after 5 minutes. A game that ends during the load
   is a crash; **Stop** cancels the load. The save's own events are left to the
   player.

## Stop and exits

- **Etch: Stop the Live Game**, the status bar item, or closing the VS Code
  window: a loaded game is saved first through the plugin's `save`, the game's
  own `autosave` (it writes `autosave.eu4` and keeps the two before it as
  `old_autosave.eu4` and `older_autosave.eu4`; the console's `savegame`
  writes nothing), waiting up to 30 s until the file is written. Then the
  process is closed after its PID, path and creation time are checked, with
  any crash reporter it started. In the main menu, in ironman and in
  multiplayer nothing is saved.
- **A quit from the game** (exit code 0, or an unknown code with no crash
  reporter) is a stop, not a crash.
- **Exit to Main Menu** ends the process (exit code 0), which starts itself
  again as a child with the same image (H6). The live game looks for that
  `eu4.exe` child for 10 s and adopts it when its plugin answers on the same
  session's pipe within 15 s: its identity is checked and recorded in the lock.
  In the live run the child wrote no Anvil log and served no pipe, so it runs
  without Etch's plugin: the live game then closes it after the identity checks
  and stops, saying so. Neither is a crash or a second game.
- **Etch: Open the Live Game's Saves Folder** opens the private `save games/`.

## Reload policy

`policy.ts` decides, the plugin runs one job on the main thread
([plugin-protocol.md](plugin-protocol.md), `reload`). Text files go to it when
VS Code saves them; textures when an image editor writes them into the
workspace and they stay unchanged for 300 ms.

| Saved file | What the live game does |
| --- | --- |
| not in a folder the game reads (a README, `.etch/`) | nothing |
| another mod's copy wins in the playset | nothing; a `game-original-differs` warning names the mod |
| a `.gui` file with a listener (the province view, the country view's tabs, the ledger, settings, the event window, any other) | `reload <file>`, stale check; counted as a panel rebuild |
| one of the in-game idler's 13 files (`main`, `topbar`, `menubar`, `macrobuildinterface`, `macrobuildinterface_override`, `papacy`, `great_powers`, `parliament`, `mapmode_more`, `more_interface`, `unitpanel`, `outliner`, `core`) | `reload <file>`, stale check; counted as a HUD rebuild |
| `provinceview.gui` | as a panel; when the rebuild shows the view it was closed, the plugin closes it again with Escape (H2) |
| `speed_controls.gui` | `reload`, then `reload topbar.gui`, which rebuilds it; a HUD rebuild (H6) |
| `countrydiplomacyview.gui` | an open `DeclareWarDialog` is closed through the game first; Etch asks the player to open it again |
| `countryview.gui`, `core.gui`, `.gfx`, fonts, `common/custom_gui`, `common/scripted_guis`, a `.gui` with a top-level name written twice, any other file the game reads only at start | planned restart, with the reason (`core.gui` is in the idler's list, but its templates build windows nothing rebuilds: a reload left the map's unit icons stale on screen, live) |
| `localisation/*.yml` | `reloadloc`, then `reload` of the listened panels whose windows are on screen (from the plugin's list of visible windows) and of `topbar.gui` once when a HUD file's window is: any HUD file rebuilds the whole HUD. Other visible files are not reloaded (live: `mapicons.gui` left the unit icons stale) |
| a texture | `reloadtexture` with every spelling the playset's `.gfx` files use; "Reload failed" is not an error |
| a texture created after the start that `error.log` shows was drawn missing | planned restart (H9) |

Never `reload guianim`, `reload texture` or `reload assets` (H10): the plugin
refuses every console line but `reload <name>.gui`, `reloadloc` and
`reloadtexture <texture>`. In ironman and multiplayer the plugin refuses
reloads (the console would too); Etch says so once per game session and never
goes around it.

### Stale windows and leaks

The plugin reads the top-level windows through `tongs.ui` before and after the
job, hidden and stale ones too. A window built from the saved file before the
job whose widget id is still alive after it was not rebuilt: it is **stale**
(H3). Ids only: a liveness read of the definitions is not trusted, since the
game reuses their memory. Hidden stale rows hold nothing; a **visible** stale
window asks for a planned restart.

HUD rebuilds leak about 40 top-level windows and 1 MB each: the 10th asks for a
planned restart (the tested range). Panel rebuilds leak about 0.6 MB each and
are counted; past the tested 20 the log says so, and nothing more.

### `error.log`

Before a job the new lines are skipped; 250 ms after its answer the lines the
job added go to Problems on the saved file (source "Etch live game"), through
the core's `errorLogDiagnostics`: a line naming the file's line goes on that
line, a missing sprite on the widgets that use it, anything else on the
file's first window. Repeats are collapsed with their count (a texture drawn
missing writes about 220 lines a second, H9), and the two lines the game writes
on every vanilla province view reload (`Missing Button 'close_button'`,
`Missing Icon 'remove_parliament'`) are left out. A console line the game
refused is a `game-console-answer` error.

**The start report (ADR 0007, part 1).** The lines `error.log` holds when the
process gets ready, what the game wrote while it loaded, are no longer only
counted: collapsed as above, each goes to Problems (source "Etch game start",
code `game-start-log`, its own collection, replaced at each start) when it is
about a file of the edited mod. The core's `readStartLine` reads what a line
names, in the shapes EU4 1.37.5 writes (`file: … line: N`, `File: "…" … near
line: N`, a path that starts the message, `Key: …`, `in a trigger <key>`):

- a line that names a file and a line goes on that line, without its
  indentation, when the edited mod wins the file in the playset;
- a line that names a file but no line goes on the window it names
  (`… in window 'name'`), else on the file's start;
- a line that names only a key goes on the key's first whole-word place in the
  edited mod's files (in path order, without `gfx`, `music`, `sound`, `.git`
  and `.etch`, at most 20,000 files): a localisation line's key in its `.yml`
  files, any other key in its `.txt`, `.gui` and `.gfx` files;
- a line about another mod's or the game's file, a key the mod does not
  write, or nothing at all is only counted, in Etch's log
  (`Start report: …`).

A file's several parsing errors come as a `Parsing Errors. File: "…"` line
and an indented `[0]: …, near line: N` line each; each indented line counts as
a `Parsing Error` of that file. A parsing error (`Parsing Error`,
`Unexpected token`) is an error, the rest warnings. The notes of Anvil's log throttle are not lines of their own: `logged
10 times; …` is dropped, and `repeated N more times …` adds N to its line's
count. On the lab's machine, a player profile's `error.log` with an Anbennar
playset (61 lines, 30 after collapsing), with Anbennar as the edited mod, gave 6
problems (2 on their line, 2 on their window, 2 by their localisation key), 13
lines about other files and 11 placed nowhere, in 3–10 s: a key the mod does
not write makes the search read all its 14,188 text files.

## Planned restarts

A planned restart has a cause from the table, a visible stale window or the HUD
limit. Etch shows "Restart needed: <reason>" with **Restart Now** and
**Later**; until then the live game is `stale`: reloads wait, and the status
bar item says so and restarts it on a click. Etch never restarts a played game
without the click, except after a crash.

**Restart Now** saves through the plugin (`autosave.eu4`, as for a stop),
closes the game and starts it again from the newest private save, which is
that one, with VS Code's progress shown. In any playset it answers the
achievements notice and is ready once the save is loaded (start, step 6). A
game that does not write the save within 30 s is closed
anyway, and the restart continues the newest save there is.

## Crashes

The watchdog (1.x's, [game-host.md](game-host.md), "Restart and watchdog")
pings the plugin every second. A crash is only what shows the game or the
plugin is gone:

- a dead process (an exit that is not a quit or Exit to Main Menu);
- a hang: no answer to a ping for 60 s. The plugin answers on its pipe thread
  while the game's main thread is stuck, so silence means a dead plugin;
- a console fault in a reload;
- a start that ends, or whose plugin gives no answer for 60 s.

A main loop that stands still is not a crash, whether the window responds or
not. Loading a save, starting a new game from the country selection, a save or
an autosave, and a big event each run as one frame of the main loop, and in the
Anbennar playset Windows marks the window not responding meanwhile (the 2.0.0
trial: 1.x's rule of 10 s without a frame and a window not responding closed
the game three times while the player started a new game). When the frame
counter has stood still for 5 minutes (the plugin's own save or reload counts
as moving, `busy`), Etch logs a warning and asks **Keep Waiting** or **Close and
Restart**. It closes the game only on that answer, and not when the game drew
frames again in the meantime; that restart is the player's and is not counted
as a crash.

After a crash the game starts again at the newest private save (an autosave,
the save of a stop or a planned restart, or a manual save). The third crash within 5 minutes
stops the live game and names the last cause with the end of `error.log`.

## Reopening the view

A restart closes the province view, and a reload of `provinceview.gui` leaves
the province's name blank in the view's header (H8). Etch brings back the
province the player was editing in both cases, through Tongs' in-process
service `tongs.navigation` (Tongs 0.24, Tongs' ADR 0004): the game's own
province selection (`0x139C830`) with the checks of Tongs' `province open`,
read in `eu4.exe` (Tongs' `research/province-navigation`, tongs#96) and
checked live in Tongs 0.21. Etch's plugin calls no game address of its own for
it, so `affects_gameplay = false` stays true: selecting a province changes only
the camera, the selection and the open views, and the one case in which
opening a view changes the game (it would post the command that makes the
player discover the owner's capital) is refused, never made.

- **What is remembered.** The plugin reads the selection every 15 frames and
  puts the province on screen into every ping (`province_view`: the province
  id and its window, `provinceview`, or `colonisationpanel` for a province
  without an owner). The extension's `reopen.ts` remembers it with the game
  session it was seen in; a ping of that session with no province on screen
  forgets it (the player closed the view), and so does another session (the
  player loaded another game).
- **After a restart** (a planned restart and a crash alike), it reopens the
  province when the save the restart continues is the game it was shown in: a
  save written since that session began (the restart's own `autosave.eu4`, the
  game's monthly autosave, the player's save), or the save the process started
  from while it was in its first session. Otherwise it says why it did not.
  Once the save is loaded (the game session is up and two frames passed) it
  sends `reselect` with the province id. The plugin calls nothing when the
  player came first: a province selected (even with its view closed again), a
  province view or colonisation panel open, or a view of the session (the
  country view, the ledger). Otherwise Tongs' `open_province` moves the camera
  to the province and selects it, as the game's province links do; two frames
  later the plugin checks that the view shows it. Tongs refuses a province the
  player cannot see (terra incognita, in an older save too), a sea or a
  wasteland, a selection the game blocks, and the discover case; Etch then says
  why, except when the player came first.
- **After a reload of `provinceview.gui`** with a province on screen: the game's
  rebuild (the view's slot `0x10`, `0x1345F40`) rebuilds the window, selects the
  view's province itself, then clears the province and capital names the view
  caches (`+0x960`, `+0x980`); the view sets the header's `provincename` only
  when that cache differs from the province's name (`0x13470C0`, the view's
  slot `0x48`, run by its refresh), so until the next refresh the name is blank.
  The policy sends `reselect: true` with the reload (`RESELECTED_BY_REBUILD`),
  and the plugin selects the province on screen once more at the end of the
  job, without moving the camera and without closing anything, only when the
  view still shows that province. It never selects another province: a
  province change would run `0x134A930`, which posts a rename when the name
  box holds a text other than the province's name.
- **The country view** is not reopened: after a restart Etch says to open it
  again when it was on screen at the last reload.
- Without `tongs.navigation` (a Tongs before 0.24) the plugin says so in the
  log, pings carry `province_view: null`, and Etch says after a restart that it
  did not reopen the view.

## Pick mode

Pick mode (spec section 7, etch#158) points at a widget in the live game and
opens the definition the game built it from. The plugin's half (the hotkey,
the swallowed click, the outline and label, the stack under the pointer) is
in [plugin-protocol.md](plugin-protocol.md), "Pick mode"; the checks it rests
on are in [pick-mode-checks.md](pick-mode-checks.md).

- **On and off.** The hotkey in the game (`etch.liveGame.pickModeKey`,
  default `Ctrl+Shift+E`), or **Etch: Toggle Pick Mode**, which also asks the
  plugin to bring the game forward. The key is written to the plugin's Anvil
  setting (`anvil/data/etch/settings.toml`) before every start and sent over
  the pipe when the setting changes while the game runs. When the game is
  ready the extension sends the key, the mod that supplies each of the
  playset's interface files (for the label) and VS Code's window: the
  extension host's parent process, VS Code's main process, which owns the
  windows, and the workspace's name, which its title holds.
- **What a pick opens** (`pick.ts`): the picked widget's game path resolved to
  the playset's winning file. In that file, as the editor has it (its buffer
  when it is open), the widget whose opening `{` is on the reported line and
  whose name matches (H2: the keyword may be on the line before); else, when
  the file changed since the game read it, the widget found by the names of
  its chain from the outermost parent in the same file; else the first widget
  of its name; else the file at the reported line. A stale widget has no file:
  it opens by its names in the nearest file of its chain.
- **Templates.** Where the chain's file changes above the picked widget (a
  list row built by name, a `core.gui` scroll bar part, an icon template from
  another file, H3), the widget that references the template opens first, and
  **Go to template** opens the picked widget's own definition.
- **Sprites.** An icon or button that names a sprite (`spriteType`,
  `quadTextureSprite`) offers **Go to sprite**, through Etch's `.gfx` index:
  the game keeps no file or line for sprites (H9).
- **Read-only.** A file outside the edited mod (vanilla, another mod) opens
  read-only for the session, with "Defined in <mod>, read-only" and
  **Override in my mod**.
- **Override in my mod** (also **Etch: Override in My Mod** on any interface
  file of the playset): copies the winning file byte for byte to the same game
  path in the edited mod's folder and opens the copy at the same line. It
  warns, and still copies, when a later mod of the playset has the same file;
  if the mod has the file already nothing is copied. A `.gui` file created
  after the start reloads like any other (H9 of the reload checks).
- **VS Code in front.** The game is the foreground process at the click, so
  the plugin calls `AllowSetForegroundWindow` and brings VS Code's window
  forward itself; the extension then shows the file at the line. Pick mode
  stays on. The log line of each pick gives the time from the click (the
  plugin's system clock) to the line shown in the editor.

## Live snapshot

A live snapshot (spec section 7, etch#170) is every widget of one top-level
window as the live game showed it, hidden ones too: path, type, `visible`,
`enabled`, `checked`, text and rectangle, the fields of `tongs.ui` version 1,
read in one `find` on the main thread (the plugin's `snapshot`,
[plugin-protocol.md](plugin-protocol.md)). The core's `profile/live.ts` holds
the format and what the preview takes from it; the extension's
`preview/live-snapshots.ts` keeps them.

- **Taken** by a pick (the plugin pushes the snapshot of the picked widget's
  top-level window right after the pick), by **Etch: Snapshot from the Live
  Game**, or by **Refresh from live game** in `Data ▾`, of the previewed
  window when the game shows it ("not on screen" otherwise). No snapshot is
  taken of a stale window; stale widgets inside one are left out and counted.
- **Format:** JSON, `formatVersion: 1`: the window, the time, the save the
  live game started from, the game date (`gameDate`, `1444.11.11`), the
  SHA-256 of the window's winning `.gui` file, the game process (PID and start
  time), the game window's size, the widgets and the stale count. A list box's
  rows are by position, `…/listbox/row[2]/…`: a window under a list box is one
  of its rows, numbered in the order the game holds them. The game date comes
  from `anvil-game`'s `date` (Anvil 1.6.0 and later), read with
  the widgets; a snapshot from the main menu, or from a game with an older
  Anvil, has none and is otherwise the same. `Data ▾` shows it with the time
  and the save: "as of 06:00:00, 1719.3.17, Russia1719.eu4". Checked live on
  2026-11-02 (etch#250), vanilla, a private install made by `prepareInstall`
  with the plugin of the branch, three starts under the lab's procedure: the
  main menu on Anvil 1.6.1 (`country_selection_panel`, `date` `null`), the
  corpus save on Anvil 1.6.1 (`speed_controls` and `topbar`, `1719.3.17`;
  `DateText` showed "17 March 1719") and the same save on Anvil 1.5.2's
  loader and `anvil-game` (`date` `null`, the snapshot otherwise the same).
  The game drew 38–162 frames a second.
- **Kept** in the extension's workspace storage (`live-snapshots/<playset>/
  <window>.json`), the latest per top-level window and playset; a snapshot of
  another playset drops the others. Never in the mod's project, never shared
  or exported, but for the fields of one difference that **Report to Etch**
  lets the author send (below).
- **Texts:** the top layer of `Data ▾`, matched by widget path; a value whose
  widget the window no longer has falls through to the lower layers, and
  `Data ▾` counts it ("N values no longer match"). After a restart or with
  another save it is marked "older"; it never expires by time.
- **Selectors (`live`):** the `resolution` selector takes the game window's
  size; every other selector the value whose rules and groups predict exactly
  the visibility the snapshot shows for the widgets they name (the default
  when several fit; when none fits, `View ▾` names it and the selector keeps
  its other source). Two passes, so that one selector's value can follow
  another's. Etch reads no facts from the game.
- **Against the profile:** where the profile, with those selectors, still
  predicts otherwise than the game showed (a widget whose parent the game
  showed, created in the view, shown or hidden against the game), the path
  becomes a toggle "from the game": applied before the hand toggles, marked in
  the Widget Outline, counted in the `View ▾` label ("live · 2 from the game")
  and noted as "Profile differs in N paths" beside **Open profile** and
  **Save as view**. Etch writes no rules, and the differences are not
  Problems.
- **A pick** pins the preview on the picked widget's top-level window with
  its view cleared to the game's (no view, no selector set by hand, no hand
  toggles) and the live layer on. A pick is a moment: the preview does not
  follow the game afterwards.

## Compare with Live Game

**Etch: Compare with Live Game** (spec v3 section 4), also a button of the
live layer in `Data ▾` and beside "Profile differs in N paths" in `View ▾`,
compares the previewed window's **offline preview** with a live snapshot of
it and lists each **live difference** in Problems.

- **The snapshot:** a fresh one when the live game shows the window, else the
  stored one. Either must have the SHA-256 of the previewed file as it is on
  disk now, and the file must be the one the game takes and have no unsaved
  changes; otherwise Etch says so and does not compare.
- **The offline preview:** the window laid out at the snapshot's screen with
  its profile where it has one, the profile's selectors at the values that fit
  the snapshot, and the snapshot's texts and list rows as sample data; not the
  snapshot's positions, visibility, states or toggles from the game. A window
  without a profile is the outline with the snapshot's texts.
- **The comparison** is the coverage survey's: `offlinePreviewLayers`,
  `planSnapshot` and `compareLive` in `@etch/core`'s `corpus/live-compare.ts`,
  the survey's `outlineGeometry` and `visibilityAgreement` over a plan built
  from the snapshot as the survey builds one from a capture. The survey's
  measure "with profiles and live texts" goes through the same functions, and
  the coverage report notes any view where the command, from each root's
  snapshot, would find otherwise than the survey from the capture; on the
  survey's captures of 2–6 November 2026 (vanilla, Anbennar alone and Bigger
  UI at both resolutions, 248 views with a profiled root) it finds none. A
  snapshot names a list's rows by position; since 2.7.0 it keeps the game's own
  path of such a row too (`gamePath`), which the comparison pairs by. Widgets
  whose name has a space have a path step by the game's position (`[46]`),
  which takes the name of the definition's children stepped the same way, in
  order.
- **In Problems:** the collection `etch-live-compare`, at Information, on the
  widget's definition (a widget only the game has on its nearest parent):
  where both show it but in other places, what only the game or only the
  preview has, and what one shows and the other hides. A window without a
  profile has one entry for what the game hides and the preview draws, with
  **Save as view** (a view of the mod project's profile that hides those
  widgets) and **Open profile**. A window's entries go at its next Compare or
  when its file changes, not when the game stops.
- **Report to Etch** on each entry shows the fields it sends (the widget's
  path, the kind of difference, both rects, the visibility, whether the window
  has a profile, the resolution and the versions of Etch and of the pinned
  Anvil and Tongs), then opens a new issue of `happy-dwarf-team/etch` filled
  in with them for the author to send from the browser. No file or text of the
  mod goes in it; it is the one exception to a snapshot never being shared.

## Run selection

Run selection (lab#156, decided in lab#65) runs the script selected in the
editor in the live game, through Etch's plugin and the game's console `run`;
not through Tongs, whose pipe stays off in the private install. It works in
any `.txt` file of the playset, also one the game has not read.

- **Etch: Run Selection in the Live Game** runs the selection's effects in the
  player's country, as `run` itself does.
- **Etch: Run Selection in the Province on Screen** wraps it in
  `<id> = { … }` for the province the last ping's `province_view` names; with
  none on screen the command says so and runs nothing.
- **Etch: Check Selection as Trigger in the Live Game** wraps it in
  `if = { limit = { … } log = "ETCH_CHECK <token> TRUE" } else = { log =
  "ETCH_CHECK <token> FALSE" }` and reads the answer from `game.log`, where the
  effect `log` writes `EVENT [<date>]:<text>`. With a province on screen it
  asks for the scope: the player's country or that province.
- **What runs:** the selection, or with nothing selected the statement that
  starts on the cursor's line, with its block (braces in comments and strings
  do not count); the editor then selects what ran. Etch does not parse or
  check the script (CWTools does), with one exception: a selection whose
  braces do not balance is refused before the game sees it, because the game
  runs a block that does not close without a line in `error.log` (live, below).
  Characters Windows-1252 has no byte for are written as `?`, and the notice
  says how many.
- **How:** the extension writes the script into the private profile's root
  as `etch_run_<16 hex digits>.txt`, has the plugin's `run` job run it
  ([plugin-protocol.md](plugin-protocol.md), `run`), and deletes the file
  after the answer. Runs and reloads go one at a time, in order.
- **Answers:** the new `error.log` lines of the run go to Problems on the
  selection, a line with `near line: N` on the selection's line it names
  (the wrapper's lines are counted out), any other on the whole selection;
  every line that came during the run, also the game's own (in vanilla, a
  building model the capital lacked after `add_base_tax`). A trigger answers
  TRUE or FALSE. A trigger the game cannot read is left out of the `limit`
  without stopping the run, so an unknown key counts as true: the run leaves
  `Unknown trigger type. Key: …, near line: N` in `error.log` (live, the gate
  of lab#156), and a TRUE with errors says so.
- **Limits:** only in Etch's live game, its private copy; the plugin refuses
  it in ironman and multiplayer, as it refuses reloads, before the job and
  again on the main thread, and in the main menu. The first Run of each game
  session says "Run changes the live game's private copy of the game. Your own
  saves are untouched." `affects_gameplay` stays `false`: true would make
  Anvil hold back pick mode and `confirm` in ironman and multiplayer too; the
  description in `plugin.toml` says that Run changes the private copy.
- **Run marks:** Etch keeps in its global state when the live game held what
  a Run changed: from a successful Run, or from the start of a process that
  continues such a save, until the process ends. **Continue** adds "written
  after Run changed the game" to the newest private save written in such a
  span.

## Run selection: the live run

Run on 2026-11-12 under the EU4 engine lab's procedure (its game lock for the
batch, `eu4.exe` 1.37.5 `9AD3EFE1…DC4D771A` and the Process Lasso rule
`eu4.exe,0,1-7` checked before and after and left unchanged, every process
closed after its PID, path and creation time were checked), with Etch's
plugin from this change and the pinned Anvil 1.20.0, Bellows 1.7.0 and Tongs
0.32.0. The extension's modules (`process.ts`, `pipe.ts`, `run-script.ts`,
`error-log.ts`) drove the plugin from the lab's Node script the way
`LiveGame.runScript` does, not from VS Code. Tongs' pipe and input were on in
the lab's copy for the reads (`player`, `country`, `province`) and to open the
capital's province view. Saves were copies: vanilla Russia 1719.3.17
(1920×1080), and Anbennar with Proper 2K UI Enhanced and P2KE Patch -
Anbennar, Verne (`A33`) 1444.11.11 (2560×1440). Twelve runs in each; `run` took
0.26–7.8 ms on the main thread.

| Check | Vanilla (RUS) | Anbennar (A33) |
| --- | --- | --- |
| `run` before the save was loaded | `not_in_game` | `not_in_game` |
| country: `add_treasury = 500`, `set_country_flag`, `capital_scope = { add_base_tax = 1 }` | `<file> executed`; the capital's base tax 32 → 33 | executed; base tax 5 → 6, the top bar's gold 54 → 554 |
| trigger `has_country_flag` of that flag / of another / `tag` with a `NOT` | TRUE / FALSE / TRUE | TRUE / FALSE / TRUE |
| province on screen (the capital, 33 and 292): `add_base_production = 1` | 9 → 10 | 5 → 6 |
| province trigger `is_capital = yes` / a base production it does not have | TRUE / FALSE | TRUE / FALSE |
| `add_treasuryy = 5` between two good lines | executed; `Parsing Error. … Unknown effect type. Key: add_treasuryy …, near line: 2`, on the selection's second line | the same |
| a block that does not close (`capital_scope = {` and a line) | executed, no line in `error.log`: refused by Etch since | the same |
| `add_treasury = lots` | executed, no line in `error.log` | the same |
| trigger `adm_techh = 99` (unknown) | TRUE, with `Unknown trigger type. Key: adm_techh …, near line: 3` | the same |
| unknown trigger beside a false one | FALSE, the same error | the same |
| a file that is not there (`etch_run_deadbeef.txt`) | success false, no text | the same |
| `file` `events/x.txt` | `bad_request` | `bad_request` |

The game wrote a multi-line entry for the unknown trigger (`Parsing Errors.
File: …`, then `[0]: …` lines): each line goes to Problems, the indented ones
on the selection's line. Not checked live: ironman and multiplayer (the
plugin's unit tests), the commands, notices and Problems inside VS Code, and
the Run marks in **Continue** (unit tests).

## The script check: the gate run (ADR 0007)

Run on 2026-11-21 under the EU4 engine lab's procedure (its game lock for each
batch, `eu4.exe` 1.37.5 `9AD3EFE1…DC4D771A` and the Process Lasso rule
`eu4.exe,0,1-7` checked before and after and left unchanged), with the builds
of the Etch 2.13.0 VSIX (its plugin, Anvil 1.25.0, Bellows 2.1.0, Tongs
0.37.0). The extension's modules from the start report's branch
(etch#570: `install.ts`, `process.ts`, `run-script.ts`, `error-log.ts`,
`start-report.ts`) drove the game from the lab's Node script, not from VS
Code. Vanilla only: the vanilla Russia 1719.3.17 save (1920×1080) and a test
mod of deliberate errors as the edited mod:

- `events/etch_check.txt`: `adm_techh = 1` and
  `has_country_modifier = etch_no_such_modifier` in a `trigger`,
  `add_treasuryy = 5` and `add_treasury = lots` in an `immediate`;
- `common/scripted_triggers/etch_check.txt`: an extra `}` between two
  triggers;
- `localisation/etch_check_l_english.yml`: a title with `ő`, which
  Windows-1252 lacks.

A first start held at the achievements notice a mod brings (no game session in
5 minutes); the second confirmed it, as the Anbennar runs do, and loaded the
save in 7.4 s.

**The start report** (part 1). The game wrote 7 lines at ready; with the
fixes of etch#570, 5 after splitting and collapsing, all on the mod's files:

| Line the game wrote | Placed |
| --- | --- |
| `Parsing Errors. File: "events/etch_check.txt"`, `[0]: Unknown trigger type. Key: adm_techh: adm_techh, near line: 9` | line 9, error |
| the same block's `[1]: Failed to create trigger: 1, near line: 9` | line 9, error |
| `Parsing Error. … Unknown effect type. Key: add_treasuryy: add_treasuryy, near line: 13` | line 13, error |
| `Unknown country-modifier in a trigger etch_no_such_modifier` | by its key, line 10 of the event |
| `Error in localization value! Key: "etch_check.1.t", Error: "Couldn't find Latin1 character for c5 91"` (×2) | by its key, line 2 of the `.yml` |

`add_treasury = lots` and the extra `}` wrote nothing.

**The wrapped blocks** (part 2's hypotheses). Each ran through the plugin's
`run` job in the player's country scope, as Run selection runs a selection;
the lines are those `error.log` gained during the run:

| Block | `error.log` | Ran? |
| --- | --- | --- |
| control: `add_treasuryy = 5` and `set_country_flag = etch_gate_control` | `Unknown effect type. Key: add_treasuryy …, near line: 1` | yes: the flag was set |
| H1: both inside `if = { limit = { always = no } … }` | `Unknown effect type. Key: add_treasuryy …, near line: 2, Last good read: always=no` | no: the flag was not set |
| H1: `add_country_modifier = { name = etch_no_such_modifier duration = 1 }` inside that `if` | `Unknown modifier-type 'etch_no_such_modifier'.` | no |
| H2: `if = { limit = { always = no adm_techh = 99 } }` | `Parsing Errors. …`, `[0]: Unknown trigger type. Key: adm_techh …, near line: 1`, `[1]: Failed to create trigger: 99, near line: 1` | no |
| H2: `has_country_modifier = etch_no_such_modifier` after `always = no` | nothing | no |
| H3: the province trigger `is_capital = yes` after `always = no` | nothing | no |
| H3: the province effect `add_base_tax = 1` inside the false `if` | nothing | no |
| H3: `is_capital = yes` checked as a trigger in the country scope | `Script error! … Trigger condition set on the wrong scope: Scope.GetProvince()` | yes, FALSE |

So:

- **H1 holds.** The game reads a false `if`'s effects when it reads the run
  file. It logs their unknown keys with the line in the file, and runs none of
  them. It even logs an unknown modifier name in an effect, which the start
  report gets only from a trigger.
- **H2 holds for keys, not for names.** An unknown trigger key after
  `always = no` is logged. An unknown modifier name in `has_country_modifier`
  is not: the game names it only when the trigger is evaluated, as the start
  report's `Unknown country-modifier in a trigger` line is.
- **H3: a wrapped block logs no scope errors, and no false ones.** The game
  finds a wrong scope only when the trigger or effect runs.
- **H4 is not tested in this run.** The plugin refuses every console line but
  `reload`, `reloadloc`, `reloadtexture` and `run`. A later start tested it
  (below).

**H4, the same day.** One start under the same procedure (the game lock, the
EXE hash and the Process Lasso rule checked before and after, unchanged), the
Etch 2.13.0 VSIX's builds in a private install of its own, vanilla and the
Russia 1719.3.17 save, no mod. Only for this start, the VSIX's Tongs 0.37.0 had
its pipe on (`enabled = true`, `input = false`) and the module
`tongs.game_calls` in `anvil.toml`'s `enabled_modules`. The console lines went
through the lab's `tongs` MCP server, each checked against the game's PID and
creation time. It was a marked run, not a measurement.

| Console line | Answer | `error.log` gained |
| --- | --- | --- |
| `help validateevents` | "Validates all events without triggering it" | nothing |
| `help verify_loc` | "Verifies the localization keys" | nothing |
| `validateevents` | no text, 8 ms | 9 lines: `Undefined event target: …` and `… tooltip: …` for `ancestral_lands`, `advisor_enemy_country` and `exile_country`; three `Trigger condition set on the wrong scope: Scope.GetProvince()` (`owned_by`, `province_id` twice) |
| `verify_loc` | no answer within the pipe's read timeout; done a moment later | 23,553 lines `l_spanish: <key> missing`, one per key, Spanish only |

Neither command's lines name a file, an event id or a line, so Etch could
place them only by a key, and `verify_loc`'s are about a translation, not an
error. ADR 0007 builds no third part on them.

Not run: the Anbennar save, Problems inside VS Code (the extension's tests
cover the Diagnostics), and ironman and multiplayer (the `run` job refuses
them).

## Check File in the Live Game (ADR 0007, part 2)

**Etch: Check File in the Live Game**, and with `etch.liveGame.checkOnSave`
each save, checks the open file of `events`, `decisions`, `missions`,
`common/scripted_effects` or `common/scripted_triggers`:

- **What is read:** the core's `planCheck` parses the file (script mode) and
  takes an event's (`country_event`, `province_event`) `trigger`, `immediate`,
  `option` and `after`; a decision's `potential`, `allow`, `effect` and
  `provinces_to_highlight`; a mission series' `potential` and each mission's
  `potential`, `trigger`, `effect` and `provinces_to_highlight`; each scripted
  effect or trigger without a `$` or a `[[PARAMETER] … ]` block. An `option`'s `name`, `ai_chance`,
  `highlight` and `goto` are left out, and its `trigger` is a trigger block of
  its own.
- **The wrappers:** a trigger block becomes `if = { limit = { always = no` …
  `} }`, an effect block `if = { limit = { always = no }` … `}`, each wrapper
  on its own line and the block's entries on their own lines between, so that
  each run-file line has one file line (`CheckChunk.lines`); line ends are
  counted as VS Code counts them, a lone `\r` included. A file whose braces do
  not balance, or with a quote that does not close (the parser cuts it at the
  line end, the game reads on to the next quote), is refused with the line, as
  Run selection refuses a selection. Run files stay under `MAX_SCRIPT` (whole
  blocks per file); a block larger than that goes in a file of its own.
- **How:** `LiveGame.checkScripts` runs the files through the `run` job as
  Run selection does, behind the reloads, but opens no Run mark and gives no
  first-Run notice: nothing in a false `if` runs (the gate, H1).
- **Answers:** `mapCheckErrors` splits the game's multi-line parsing errors
  (and drops their `Last good read` tail), places each line by its
  `near line: N` through the line map, else by the first place the file
  writes the key the line names (`Key: …`, `Unknown modifier-type '…'`), and
  sends lines that name neither to the output: the game writes lines about
  other things meanwhile. `error.log` is read once before the first run and
  after each run; a parsing error that names another run's file goes to that
  run (`assignCheckLines`), so a line that comes late is not lost. A file
  edited while the check ran gets no Problems: the lines would no longer fit.
  Problems source "Etch game check".

**The live run, 21 November 2026, vanilla.** The lab's procedure as for the
gate (its game lock, the EXE hash and the Process Lasso rule checked before
and after, the Etch 2.13.0 VSIX's builds, the gate's test mod), with the
branch's own modules (`planCheck`, `mapCheckErrors`, the `run` job as
`checkNow` drives it) from a Node script. The checked files were copies
outside the game's folders, so the start did not read them:

| File | Error written | Placed |
| --- | --- | --- |
| an event | `adm_techh = 1` in `trigger` | line 9, on the key, and its `Failed to create trigger` on line 9 |
| | `add_treasuryy = 5` in `immediate` | line 13, on the key |
| | `dip_techh = 2` in the option's one-line `trigger = { is_at_war = yes dip_techh = 2 }` | line 18, on the key |
| a decision | `is_at_warr = no` in `potential` | line 6, on the key |
| | `add_country_modifier = { name = etch_check_no_such_modifier … }` in `effect` | line 14, on the name (`Unknown modifier-type`, no line: by the key) |
| a scripted effect | `add_stabilityy = 1` | line 3, on the key |
| the gate's scripted trigger file | an extra `}` | refused: line 4 |

Every run answered `executed`. The flags that the option's, the decision's
and the scripted effect's `set_country_flag` would have set were all unset
afterwards (`has_country_flag`, checked as a trigger: FALSE). The event's
`has_country_modifier = etch_no_such_modifier` and `add_treasury = lots`
wrote nothing, as the gate found, and the scripted effect with `$amount$`
was left out. The game's own `Country::GetRelativeStrength() is zero` lines
of the load came before the checks.

Not run: VS Code itself (the command's notices and Problems; the extension's
glue is covered by its types), the Anbennar save, and a file over
`MAX_SCRIPT`.

**The live run, 21 November 2026, Anbennar.** The same procedure and builds,
with `etch` at `main` after etch#579, on the playset Anbennar, P2KE and its
patch, and the gate's test mod as the edited mod, the save of Verne
1444.11.11 at 2560×1440. The game was ready in 26.3 s and in the save 9.3 s
later.

- **The start report:** 10,881 lines (10,872 distinct). The test mod's four
  were placed as on vanilla (line 9 twice, line 13, and the modifier by its
  key on line 10); the `.yml`'s Latin1 line did not appear with this
  playset. The rest name no file of the edited mod and stay in the output:
  5,432 pairs of `Could not open file: history/<id> - <name>.txt` and
  `Invalid file when updating checksum`, and 12 `Unknown country 'SWE' in tag
  trigger` and the like.
- **The test files** were placed as on vanilla, line for line (the table
  above), and the scripted trigger file was refused at line 4.
- **Anbennar's own files**, checked as copies: `events/Flavour_Feiten_Y20.txt`
  (906 KB, 353 blocks in five run files), `decisions/EscannFormables.txt`
  (69 blocks), `missions/00_Generic_missions.txt` (34) and
  `common/scripted_effects/00_scripted_effects.txt` (101). Every run answered
  `executed` in 3–17 ms and the game wrote nothing: no false error on 557
  blocks of a large mod's script. Two of the event file's run files held one
  `option` each of 351 KB, over `MAX_SCRIPT`: a block larger than the limit
  goes in a run file of its own, and the game read it.
- **The flags** of the test files were all unset afterwards.
- **A glued line.** The game wrote a `[bitmapfont.cpp:3424]: Could not find
  coloring for character '` message without its line end, and the event's
  `Parsing Errors` header went on in the same line. The errors were placed,
  but the first carried the font message in front of it. `splitParsingErrors`
  now splits a line where another `[file.cpp:N]: ` source starts in it
  (`unglueLine`), for the start report and Check File alike.

Not run: VS Code itself, and the check of a file the start read (the copies
were outside the game's folders).

**A `=` with no key, 21 November 2026, vanilla.** etch#588 keeps an operator
the parser skips in the run file, on a line of its own. One start under the
same procedure (lock, EXE hash, Process Lasso rule before and after,
unchanged), `etch` at `main` after etch#588, the Russia 1719.3.17 save. The
event's `trigger = { = is_at_war = yes }` (file line 6) and `immediate = { =
add_prestige = 1 set_country_flag = … }` (line 9) gave:

- `Unknown trigger type. Key: =: =, near line: 3`, with `Failed to create
  trigger: is_at_war` and `Failed to create trigger: yes`: the game reads the
  rest of the line wrong too. Placed on line 6, the first two on the `=`.
- `Unknown effect type. Key: =: =, near line: 7`, twice. Placed on line 9, on
  the `=`.
- The option's `add_treasuryy = 5`, as before, on its line. The run answered
  `executed` and the flag stayed unset: nothing ran.

The game's `near line` names the line after the `=`, the entry's line in the
run file; both run-file lines map to the same file line.

## Which localisation value the game shows

Two starts on 21 November 2026, under the lab's procedure (the game lock, the
EXE hash and the Process Lasso rule checked before and after, unchanged), the
Etch 2.13.0 VSIX's builds with Tongs' pipe on (`input = false`) and its game
calls module. Vanilla with one test mod, on the Russia 1719.3.17 save. The
mod's event `etch_loc.1`, fired with the console's `event etch_loc.1`, names
one key in each text slot. Tongs' `ui find` read the event window's texts. It
was a marked run, not a measurement.

| Key, slot | Defined in | The game showed | Etch before |
| --- | --- | --- | --- |
| `ETCH_LOC_A`, title | the mod's `a_etch_loc_l_english.yml` and `z_etch_loc_l_english.yml` | the `a_` file's | the `z_` file's |
| `ETCH_LOC_B`, description | the mod's `replace/etch_loc_l_english.yml` and `zz_etch_loc_l_english.yml` | the replace file's | the same |
| `drylands`, option 1 | the game's `terrain_stuff_l_english.yml`, and the mod's file of that name with only this key | the mod's | the same |
| `savannah`, option 2 | only the game's `terrain_stuff_l_english.yml` | `Missing Localization!`: the mod's file hid the game's | the same (no value) |
| `ETCH_LOC_C`, option 3 | the mod's `a_etch_loc_l_english.yml` and `sub/etch_loc_c_l_english.yml` | the `a_` file's | the `sub/` file's |
| `NUDGE_0`, option 4 | the game's `nudge_l_english.yml` ("City"), and the mod's `etch_d_l_english.yml` | "City" | the mod's |
| `ETCH_LOC_F`, option 5 | twice in the mod's `a_etch_loc_l_english.yml` | the first line's | the second line's |

So, outside `localisation/replace/`, the first definition wins: the game's
over a mod's, an earlier path over a later one, the first line in a file. A
mod changes one of the game's keys only through `replace/`, or by a file of
the same path, which hides all of the game's file. The core follows this
since. Not tested: two replace files, two mods, and a later file against a
subfolder whose name sorts before it; Etch keeps its old order among replace
files.

On Anbennar over the game, 8 of 368,792 English keys change value under the
new rule. 7 now take the game's text over Anbennar's, such as `KOK`, `RAJ`
and `HIGH_QUEEN` from `anb_government_names_l_english.yml`. 1 takes another
Anbennar file. On vanilla alone none change.

## Which files the game reads

Four more starts the same evening, set up as in the section above: the same
test mod with up to four more events (`etch_gfx.1` to `.4`), whose files
changed between the starts. Tongs' `ui find` read each event window's texts and the sprite
of its `event_picture`. A screenshot gave the picture's colour. The game's
`error.log` was kept from each start.

| Case | The game | Etch before |
| --- | --- | --- |
| `GFX_etch_both`, `texturefile = "gfx/event_pictures/etch_both.tga"`; the mod has a red `etch_both.tga` and a blue `etch_both.dds` | blue: the `.dds` | the `.tga` |
| `GFX_etch_only`, a `.tga` path; the mod has only a green `etch_only.dds` | green | the same |
| `picture = merchants_talking_eventpicture`; vanilla's sprite is `MERCHANTS_TALKING_eventPicture` | `GFX_event_event_test`, the game's stand-in picture | not checked by Etch (script) |
| `etch_nobom_l_english.yml`, saved as UTF-8 without a BOM | `Missing Localisation!`; `error.log`: `Missing UTF8 BOM` | read |
| `etch_nosuffix.yml`, with a BOM and an `l_english:` header | `Missing Localisation!`; nothing in `error.log` | read |
| `etch_esc_l_english.yml`: `ETCH_ESC_BEFORE`, then `"a\qb"`, then `ETCH_ESC_NEXT` | the first shown; the other two `Missing Localisation!`; `error.log`: `Illegal break character (utf32=113)` at the `q` | all three read, `\q` kept as written |
| `etch_escr_l_english.yml`: `"r1\rr2"`, then another key | both `Missing Localisation!`; `Illegal break character (utf32=114)` | both read |
| `etch_escn_l_english.yml`: `"n1\Nn2"`, then another key | a new line between `n1` and `n2`; the next key shown | `\N` kept as written |
| `etch_esct_l_english.yml`: `"t1\Tt2"`, then another key | a tab between `t1` and `t2`; the next key shown | `\T` kept as written |
| `etch_escend_l_english.yml`: a key, then `"x\"` (a backslash just before the closing quote), then another key | all three shown, the second as `x\`; nothing in `error.log` | the same |

So a `.tga` path takes the `.dds` of that name whenever there is one, and a
sprite name in an event's `picture` is compared with case. Not checked: a
`.tga` and a `.dds` in different layers, a `.dds` path that exists only as
`.tga`, and the case of a sprite name in a `.gui` file. Etch follows the rows
above since: the texture candidates start with the `.dds`, and the
localisation leaves out a file without a BOM or without a language suffix
(`localisation/languages.yml`, which the game has, is still read; that the game
reads it is assumed).

An escape the game does not know (any but `\n`, `\t`, `\"` and `\\`, and `\N`
and `\T`, which read as `\n` and `\t`) makes the game stop reading the file
there: the entries before it stay, that entry and all after it are lost, and
`error.log` names only the first. Etch now does the same, with a problem on
that line. Not checked: whether a file with several language sections loses
only the rest of that section.

On Anbennar over the game, in English, 4 of 368,792 keys change value: their
`\N` and `\T` now read as a new line and a tab (`I45_bond_of_silver_desc` in
`anb_powers_and_ideas_l_english.yml` among them). None are lost: Anbennar has
no localisation file without a BOM or a suffix, and no unknown escape. On
vanilla alone nothing changes. The `.dds`-first rule changes the texture of
the 7 vanilla sprites whose `.tga` path has both files. The 7 other such
pairs are font textures, for which Etch already tried the `.dds` first
(`fontFilePaths`). Anbennar adds no pair.

## Live runs

Run on 2026-10-27 under the EU4 engine lab's procedure (its game lock for the
batch, `eu4.exe` 1.37.5 `9AD3EFE1…DC4D771A` and the Process Lasso rule
`eu4.exe,0,1-7` checked before and after, every process closed after its PID,
path and creation time were checked). The builds were this milestone's: Anvil
1.5.2, Bellows 0.10.0, Tongs 0.17.0 and Etch's plugin from the branch. The
extension's own modules (`install.ts`, `process.ts`, `pipe.ts`, `policy.ts`,
`saves.ts`, `error-log.ts`, `watchdog.ts`) drove the game from a Node script of
the lab, not from VS Code: the times below leave out VS Code's save event and
watcher. Tongs' pipe was switched on in the lab's copy for its state and the UI
steps (opening a province, the Esc menu); its input too, except where said.
Settings were copies of the player's (3440×1440 borderless, UI scale 1); saves
were copies of the precision corpus's (vanilla: Russia, 17 March 1719;
Anbennar playset with Proper 2K UI Enhanced and P2KE Patch - Anbennar: Verne,
11 November 1444). Nothing of the player's profile, saves or mods was written.

**Start and the plugin.** The plugin loaded in Anvil's main phase after Tongs,
found `tongs.ui` and served its pipe 218–234 ms after the process started.

| Start | Ready (main menu) | Then in the loaded game |
| --- | --- | --- |
| vanilla, `-continue=` a copied save | 13.2–18.9 s | 7.1–11.6 s |
| Anbennar, `-continue=` a copied save | 34.7–37.2 s | 8.7–11.5 s, the prompt answered by the first Enter 0.5 s after ready (Tongs' input off) |

**Reloads.** Times on the main thread (the console line, and the whole job with
the two `tongs.ui` reads), from the request to the answer, and from the
request to the next two frames plus planning, as median / p95:

| File | Reloads | Console | Job | Request to answer | Plan, answer and frames |
| --- | --- | --- | --- | --- | --- |
| `provinceview.gui` open, vanilla (about 1,300 top-level windows) | 20 | 74 / 81 ms | 122 / 140 ms | 134 / 153 ms | 168 / 181 ms |
| `provinceview.gui` open, Anbennar | 10 | 25 / 57 ms | 52 / 84 ms | 57 / 85 ms | 92 / 126 ms |
| `topbar.gui` (HUD), vanilla | 10 | 78–103 ms | 140–163 ms | 144–165 ms | about 195 ms |

The reads of the stale check cost 30–50 ms in vanilla, growing with the leaked
windows; the vanilla province view misses the 150 ms target (spec section 9,
reported), Anbennar's and the HUD's meet theirs.

- **Stale check:** after the first reload of a province view that had built
  culture rows, 969 of the 970 windows built from `provinceview.gui` stayed
  alive and hidden: stale (H3); the view itself was rebuilt. No visible stale
  window in 50 province view and 10 HUD reloads. Each province view reload left
  one more top-level window, each `topbar.gui` reload 42–45 (H3).
- `speed_controls.gui` was rebuilt through `topbar.gui`, not stale (H6);
  `countryview.gui` asked for a planned restart.
- **Localisation:** `reloadloc` took 177–200 ms; the reloads of the listened
  views on screen after it, 230 ms. Before the list was limited, its reloads of
  `core.gui` and `mapicons.gui` left the map's unit icons stale on screen.
- **`error.log`:** the vanilla province view's two binding lines came on every
  reload and were left out; nothing else came.
- **H2:** a reload opened the closed province view again; `window close
  provinceview` failed, and a posted Escape (with Tongs' input on and event
  windows open) did not close it, while Tongs' own Escape did.

**Saves, stops and restarts.**

| Step | Result |
| --- | --- |
| `save` (`autosave`) | answered in 3–12 ms; `autosave.eu4` written 0.55–0.63 s later in vanilla (62 MB), 0.87–0.93 s in Anbennar (111 MB) |
| stop | saved, then the verified process terminated |
| planned restart | vanilla 25.0 s (save 0.6 s, ready 13.7 s, loaded 10.0 s later); Anbennar 48.4 s (save 0.9 s, ready 34.8 s, prompt and load 11.5 s) |
| crash (the verified process terminated, exit code 1) | restarted at the newest save, `autosave.eu4`, loaded 24.3 s after the crash |
| a lock whose owner is gone (the script ended with its game) | the game was gone with its owner; the lock was cleared and taken |
| Exit to Main Menu | exit code 0; the child `eu4.exe` was found at once, wrote no Anvil log and served no pipe for 120 s, and was closed after its checks |
| a game with stale windows on screen | `autosave` deadlocked (the main thread waiting, the window taking messages, the frame counter standing); the watchdog of these runs would have called it a hang after 5 minutes (now it asks the player then). Closed and restarted at the newest save |

The first start found a bug, fixed before these runs: a player's save was
copied into the private profile before the install's record existed, so the
install refused its own folder.

**Not checked live:** the extension inside VS Code (the quick pick, the
notices, the status bar, the watchers and their latency), textures,
`DeclareWarDialog`, ironman and multiplayer, a hang timed by the watchdog,
reopening the view (H8, checked later: "Reopening the view: the live run").

## The province view after a rebuild (H2)

Run on 2026-10-27 for M10 with Etch's plugin from this change (Escape through
the game's SDL queue), in vanilla (Russia, 17 March 1719) and the Anbennar
playset (Verne, 11 November 1444, its three opening events on screen), through
the lab's script of the M8 runs, under the lab's game lock with the procedure
above; Tongs' input on in the lab's copy for opening and closing a province.

| Before the reload of `provinceview.gui` | Vanilla | Anbennar playset |
| --- | --- | --- |
| No province shown yet | the rebuild set the view visible; the Escape opened the game's menu, which the plugin closed again (`menu_undone`) — twice; without that undo (the first build) the menu stayed open | the same, once |
| A province shown, the view closed (by its close button, or Escape) | the view stayed closed: three reloads, one of them of an edited file | the rebuild set the view visible, the Escape opened the menu, undone; the view hidden after |
| The view open | it stayed open | it stayed open |

The Anbennar prompt was answered by the first Enter through the SDL queue
(4.8 s after ready). No crash. The reopening on the province the M8 check saw
(H2) did not come back in these runs; when the rebuild leaves the view open
on screen the same Escape closes it, as Tongs' did.

## A busy game (the 2.0.0 trial)

The maintainer's trial of the candidate in the Anbennar playset (Anbennar,
Proper 2K UI Enhanced and P2KE Patch - Anbennar, 2560×1440) found the live game
unusable: a cold first start passed the old 120 s ready limit and was closed,
and starting a new game from the country selection froze the main loop with a
window Windows marked not responding, which 1.x's rule took for a hang after
10 s; three of those in 5 minutes stopped the live game. The start and the
watchdog changed as described above ("Start", "Crashes").

Run again on 2026-10-28 with this change, through the lab's script of the M8
runs and the procedure of "Live runs" (the lab's game lock, hashes and the
Process Lasso rule checked before and after), in the same playset, windowed
2560×1440 (the player's settings with `windowed_resolution` and `display_mode`
changed in the copy), Tongs' input on in the lab's copy for the clicks. A
sampler of the lab pinged every 0.5 s and recorded each stretch of 2 s or more
without a frame:

| Step | Result |
| --- | --- |
| cold first start (a new private install and profile) to the main menu | pipe up after 232 ms, ready after 39.7 s, frame 0 and the window responding until then; logged at 30 s |
| Single Player, Verne, Play, Normal Mode | in game; one stretch of 9.7 s without a frame, the window not responding in 9 of its samples, then 3.1 s |
| Etch's `save` | `autosave.eu4` (109 MB) written 1.0 s later, no stretch |
| speed 5 for two months, the game's monthly autosave | no stretch |
| stop, start to the main menu (34.5 s), Single Player, the saves tab, `autosave`, Play | in game; stretches of 3.6 s (reading the save's summary) and 3.6 s (the load), the window responding |
| the game's menu, Save Game (compressed) | `Verne1445_03_07.eu4` written, no stretch |
| planned restart (`-continue`) | 48.8 s: save 1.0 s, ready 34.4 s, the prompt answered by the second Enter, loaded 12.1 s after ready; stretches of 3.6–4.1 s |

No step restarted or closed the game; the watchdog reported no hang and asked
nothing (no stretch reached 5 minutes). The cold start took 40 s here, not the
trial's two minutes and more: the lab's disk cache was warm from earlier runs.
The new game's 9.7 s stretch with a window not responding is the case that
closed the trial's game; on a slower machine it passes 10 s.

## Reopening the view: the live run (H8)

Run on 2026-11-01 under the EU4 engine lab's procedure (its game lock for the
batch; `eu4.exe` 1.37.5 `9AD3EFE1…DC4D771A` and the Process Lasso rule
`eu4.exe,0,1-7` checked before and after and left unchanged; every process
closed after its PID, path and creation time were checked), with Etch's plugin
and extension modules from this change and Tongs from tongs#129 (registered as
0.24.0), driven by the lab's harness of the M8 runs with `reopen.ts`'s rule, not
from VS Code. Tongs' pipe and input were on in the lab's copy for the player's
steps (`province open` as the player's click, Escape, the reads of the header);
the last series ran with Tongs as Etch installs it, without a pipe, the header
read through the plugin's snapshot. Saves were copies: vanilla windowed
1920×1080 on the Russia save of 1719.3.17, and Anbennar with Proper 2K UI
Enhanced and P2KE Patch - Anbennar windowed 2560×1440 on Verne 1444.11.11.

| Check | Vanilla 1920×1080 | Anbennar playset 2560×1440 |
| --- | --- | --- |
| `reload provinceview.gui` with the view open, without `reselect` (the trial's case) | the header's name blank (Moskva); the pipe's `province open` of the same province brought it back | blank (Verne) |
| the same reload with `reselect` | the name stayed: Moskva, Murom, Tsargrad (a foreign province); `reselected` `opened` each time | the name stayed: Clawmarches, Watchman's Point |
| planned restart with the view open | reopened on 151 (Tsargrad), 130 ms after the load; restart 24.2 s | reopened on 51 (Watchman's Point), 221 ms after the load; restart 48.5 s |
| crash restart (the process terminated, exit code 1) with the view open | reopened on 295 (Moskva); 24.2 s | reopened on 292 (Verne); 49.3 s |
| the player closed the view, then a planned restart (vanilla) or a crash (Anbennar) | nothing reopened: "no province was on screen" | the same |
| the player had another province selected or open | `reselect` of 295 answered `moved_on` with 1754 open and with its view closed again; nothing called | `moved_on` with 289 open |
| a province the player cannot select | 3190 (terra incognita) `terra_incognita`, 1252 (a sea) `not_selectable`; nothing shown | — |
| the view closed before the reload (H2) | `hidden_again`, no `reselected`; the view off screen | — |
| Tongs without a pipe (`enabled = false`, as Etch installs it) | `reselect` of 295 `opened`; the reload kept Moskva; the planned restart (23.7 s) and the crash restart (23.9 s) reopened 295 with its name | — |

- With Tongs' pipe on, each selection that called the game counted in its
  `client_calls_total`, as Tongs' ADR 0004 says.
- The reload job's time grew from 169 to 398 ms over the vanilla series while
  its console line stayed at 108–126 ms: the stale check's reads over the
  top-level windows, which each province opened added to (1,341 to 5,498, H3),
  not the selection.
- The pipe's `selection` once said the view was visible after the H2 reload,
  while the widget tree, the plugin's read and a screenshot showed it hidden;
  the plugin reads the view window's own shown byte.
- Not checked live: an older save after a crash restart (the rule refuses
  another game; unit tests), a view of the session open at the reselect
  (`moved_on`, unit tests), the colonisation panel, and the extension inside VS
  Code.

## Open points

- **The province view's reload budget:** the stale check's two reads make the
  vanilla reload miss 150 ms at p95; reading only the windows built from the
  file, or the windows before the job from the last job's read, would cut it.
- **Saves of other playsets.** The private profile has one `save games/` for
  every playset, so **Continue** may offer the newest save of another playset.

## On Linux (Proton)

Etch starts its own private copy of the game on Linux too, through the compatibility tool Steam uses for EU4, in EU4's
Proton prefix. What differs from Windows:

- **Starting.** `proton.ts` reads Steam's `config.vdf` for the tool of app 236850, its `toolmanifest.vdf` for the Steam
  Linux Runtime it needs, and finds the prefix next to the game, then runs what Steam runs:
  `[<runtime>/_v2-entry-point --verb=waitforexitandrun --] <proton> waitforexitandrun <eu4.exe> [args]` with
  `STEAM_COMPAT_*`, `SteamAppId`, `SteamGameId` and `ETCH_HOST_SESSION`. The Steam client has to be running, as on Windows.
  Paths given to the game are written `Z:/...` (Wine's root). `ETCH_PROTON` names a tool folder when it is not found.
- **Flatpak.** VS Code from Flathub cannot run Proton and does not see host processes; programs are started with
  `flatpak-spawn --host` and the host's process table is read through it (`host.ts`, `procfs.ts`). The sandbox needs the
  `org.freedesktop.Flatpak=talk` permission, which Flathub's VS Code has.
- **The game's process.** What is spawned is Proton's launcher. The game is the `eu4.exe` of the install that appeared
  after it: a Wine process's command line starts with its Windows path, which is the image Etch compares (`posix.ts`).
  Its Linux PID cannot equal the Windows PID the plugin reports, so only that check is dropped (the session id, 128 random
  bits that only the game was given, names the pipe) and the start times are compared within five seconds.
- **The pipe.** A named pipe cannot be opened from outside Wine, so the plugin serves the session on a socket on
  127.0.0.1 as well, with a token, and the extension connects to it (`@etch/core/pipe`; docs/plugin-protocol.md, "Finding
  the session on Linux"). Before the start the extension makes a folder for the plugin's state file with mode 0700
  (`etch` in the XDG state folder, `~/.local/state/etch`; `ETCH_HOST_BRIDGE_DIR` names another) and gives it to the game
  as `ETCH_HOST_BRIDGE_DIR`. The plugin writes `etch-host-<session>.json` there; the extension removes it when the game
  has ended. No helper program is started, and nothing is added to the VSIX. Tongs' pipe, which the corpus driver and
  the media tools use, is reached the same way through the socket Tongs serves when its `bridge` setting is on
  (`~/.local/state/tongs/bridge.json`, or `TONGS_BRIDGE`).
- **Not the same as Windows.** A game that restarts itself on Exit to Main Menu is not followed: Linux re-parents the
  child when its parent exits, so `childProcesses` finds the children of a live parent only.

This path is tested with a fake Proton, a stand-in game process and a stand-in plugin (`live-game-proton-start.test.ts`);
it has not been run against the real game by the author.
