# Build handoff

## What we learned

[Setup](https://github.com/Gastly92/program-flies/pull/2)
and the [Night Shift prototype](https://github.com/Gastly92/program-flies/pull/3)
are complete. The README records the
template pin. TestFlight 0.1.0 (2) let a
player connect the timestamps and relay
log on iPhone. The tapes looked playable
but weren’t. Hints gave too much away.

## Current build — 001 to 011

The [product plan](PRODUCT.md) was approved
in [PR #4](https://github.com/Gastly92/program-flies/pull/4).
[PR #5](https://github.com/Gastly92/program-flies/pull/5)
built 001 and File Explorer.
[PR #7](https://github.com/Gastly92/program-flies/pull/7)
recorded the playtest of 0.2.0 (3) and
the design of 002. Version 0.3.0 builds
it. It went to TestFlight as 0.3.0 (4).

What 0.3.0 adds:

- A long press, or VoiceOver’s Menu
  action, opens a menu on every icon and
  file: Open, Rename and Delete. Delete
  answers “Access denied”. So does
  Rename, except on the live folder.
- Documents and folders open with one
  tap, programs with two. That now
  includes File Explorer’s own icon.
- 002 has a README. Explorer shows
  `C:\Program Flies` with `TASKBAR.EXE`
  and no Desktop folder. The installer
  fails until the folder is named
  `Program Files`, in any letter case.
- The solve installs the taskbar and
  moves to 003: a fly that opens a menu
  listing File Explorer, and a clock
  with the phone’s time.
- 003 is the temporary end. Its README
  says more levels are coming.
- `C:\History\002` keeps the wallpaper,
  the README, the folder under its
  original name and a `SOLUTION.TXT`
  that quotes the error.
- `SETUP.EXE` has a setup icon.
- File names and paths are literal in
  code, never catalog keys. The error
  and `SOLUTION.TXT` take them as
  values, so a translation cannot change
  the name the installer wants.
- The fly’s menu opens over the current
  window and closing it keeps your
  place.

What 0.3.1 changes, from the playtest
of 0.3.0 (4):

- The desktop stays. The level number is
  pinned, the icons share one centred
  column, and windows open below them
  in their own scroll area. Short
  phones and very large text get one
  row of icons (`Desk`).
- Holding fills a ring before the menu
  opens. 002 has a fly to hold: Open
  shoos it, Rename names it, Delete
  removes it. Its name, or its absence,
  is saved under `desktop.fly.v1`.
  Nothing requires it.
- 002’s README points at the fly, not
  at the gesture.
- An arrow shows briefly where the
  player taps.
- The installer’s last page has no
  Cancel. Close is still in the title.
- The missing file is `TASKBAR.CAB`.

What 0.3.2 changes, from the playtest
of 0.3.1 (5):

- Windows open over the icons and can
  be dragged by the title bar
  (`Desk.clamp` keeps the bar in
  reach). Long windows scroll inside
  themselves. The icons are a plain
  column again, with no compact row.
- The ring starts a quarter of a second
  into a hold, so a tap shows none.
- The arrow is gone.
- VoiceOver waits for release prep.

What 0.3.3 changes, from the playtest
of 0.3.2 (6):

- A window stays wholly on screen
  whenever it fits. When the keyboard
  takes room, Rename moves up with its
  field in view.
- File Explorer has a File button. Its
  menu acts on the open folder, so
  Rename no longer depends on finding
  the hold. Holding still opens the
  same menu.
- The installer now says it cannot find
  `C:\Program Files`. No `.CAB`: a
  missing file read as something to
  add.
- 002’s README points at names, not at
  holding.
- The fly’s menu has Capture where
  other files have Delete. A caught fly
  lives in `C:\FLY.JAR`, saved under
  `desktop.jar.v1`. A fly deleted in an
  earlier build counts as caught.

What 0.3.4 changes, from the playtest
of 0.3.3 (7):

- File drops its options open under
  the button, inside File Explorer
  (`ScreenID.file`), like a menu and
  not a new window.
- A hold opens the same options as a
  plain list, with what was held on
  top, and no title bar or Cancel.
- A tap beside either menu shuts it
  (`Station.dismiss`). File pressed
  again shuts its own.
- The held menu still opens where
  windows do. Opening it at the icon
  is left for later.

What 0.3.5 changes, from the playtest
of 0.3.4 (8):

- File is gone: a menu for the folder
  the player stands in was not clear.
- Rename is now part of Properties
  (`PropertiesView`): name, type, size
  and read-only. The name is a field
  only for the live programs folder
  and the fly (`Station.locked`).
- Each folder but `C:\` has one small
  Properties button in its path bar
  (`Station.inspect`). The hold menu
  offers Properties where it had
  Rename.
- Sizes are made up and fixed
  (`Models/Facts.swift`). A folder’s is
  the sum of what it holds. None is 1,
  so “bytes” needs no singular.
- Holding is still the only way to
  Capture.

What 0.3.6 changes, from the playtest
of 0.3.5 (9):

- File Explorer has a toolbar under
  its title: Up and Properties, as
  bevelled buttons (`Tool`). Both grey
  out in `C:\`. Up left the bottom of
  the window.
- Properties draws a pie of how much
  of the 4 MB disk the item takes
  (`Pie`, `Volume.share`). It sweeps
  open once, and is drawn open at
  once in previews and with Reduce
  Motion.
- “Read-only” shows only where it is
  true.
- The taskbar installer greets with
  “Taskbar Setup”.

What 0.4.0 adds, level 003:

- Each level installs a program. 003
  installs the Recycle Bin from
  `RECYCLE.EXE`, next to `TASKBAR.EXE`.
- The flies leave `~SWARM.TMP` in
  `C:\` (0.4.0 showed it on 002 as
  well, small). On 003 it fills the disk
  (`Volume.size`), and Setup answers
  “Not enough disk space”.
- The solve is the first delete that
  works. The file asks first: there is
  no Recycle Bin, so it cannot be
  undone (`ScreenID.confirm`,
  `Station.purge`). The level it was
  deleted on is saved under
  `desktop.junk.v1` (`desktop.swept.v1`
  from 0.4.1), and the install
  under `desktop.bin.v1`.
- `C:\` has Properties: the disk, its
  free bytes and the pie. The disk is
  now 16 MB.
- A file opened from a folder has a
  toolbar: Back, Properties and Delete
  (`Station.discard`). Holding is no
  longer the only way to either.
- 003’s README is about the flies’
  mess. 004 has the Recycle Bin on the
  desktop, a dawn wallpaper and the
  temporary end. `C:\History\003` keeps
  003 without the temporary file.
- Saved state moved from `Station` to
  `Ledger`. The tree of folders moved
  to `Models/Tree.swift`.

What 0.4.1 changes:

- `~SWARM.TMP` appears only on 003.
  On 002 it could be deleted before
  the level that asks for it.
- A tap on the level’s badge asks to
  start over from 001
  (`ScreenID.reset`, `Station.restart`,
  `Ledger.wipe`), so testing needs no
  reinstall.
- Until 1.0.0, saves from earlier
  builds get no migration. The code
  for flies deleted before the jar is
  gone.

What 0.5.0 adds, level 004:

- A tap on File Explorer's path opens
  the same Properties as the toolbar
  button. A playtester of 0.4.1 tapped
  the path on 002 to rename the folder.
- 004 has its installer missing (0.6.0
  changed which). The flies have thrown
  it into the Recycle Bin, whose icon
  shows it is full (`Stuffed`,
  `Volume.binned`). The programs folder
  lacks it until Restore.
- The Recycle Bin is a window of its
  own (`BinView`): Restore, what is
  inside and its original location.
  Opening the installer there answers
  that it is in the Recycle Bin
  (`ScreenID.lost`). Restore is saved
  under `desktop.restored.v1`
  (`Station.restore`).
- 004's README is about the flies
  cleaning up. `C:\History\004` keeps
  the dawn wallpaper, the README, the
  programs folder as found and a
  `SOLUTION.TXT`.
- 005 is the temporary end, on a snowy
  wallpaper (`Snow`).
- File rows are shared by File Explorer
  and the Recycle Bin (`Rows`).

What 0.6.0 changes, from the playtest
of 0.5.0 (13):

- Holding is only for the desktop. In
  File Explorer and the Recycle Bin it
  replaced the window with the menu.
  Rows there only open (`Rows`).
- A tap on the fly in its jar opens its
  Properties, so it can still be named.
- The taskbar's menu lists each
  installed program (`Volume.programs`,
  `ScreenID.tools`).
- Start over stays a tap on the level's
  badge, as the maintainer decided. The
  support page now says so.
- 004 installs Fly Sweeper from
  `SWEEPER.EXE`, in place of Notepad,
  which is gone with its Save. The
  install is saved under
  `desktop.sweeper.v1`, so a save on
  0.5.0's 005 is back on 004.
- `Board` holds the rules, `Sleuth`
  solves a board from its open squares
  alone, and `Sweeper` is the game in
  its window (`SweeperView`). After each
  look, `Board.settle` opens safe
  squares until `Sleuth` can finish, so
  no board needs a guess. Deals with
  fewer than ten safe squares left to
  find are dealt again.
- A cleared board adds six flies to
  `desktop.caught.v1`. `C:\FLY.JAR`
  shows the count and is there once it
  is above zero.
- The board itself is not saved: a
  relaunch deals another.

Left out on purpose:

- The flies do not swap the folder’s
  letters back. The saved name stays, so
  a relaunch never changes it.
- File Explorer’s own name is still
  translatable. It is a program’s title,
  not a file name or a typed answer.
- The Recycle Bin has Restore and no
  Empty. Delete still answers “Access
  denied” for everything else, so
  nothing new can go into the bin. A
  later level is meant to teach Empty:
  a delete that no longer frees space
  until the bin is emptied.
- Fly Sweeper has no timer, scores or
  sizes to choose from.

What 0.7.0 changes, from the playtest
of 0.6.0 (14):

- 005 is a level: a waiting update in
  the taskbar's menu (`Station.update`)
  restarts the computer (`RestartView`)
  and installs Notepad. Saved under
  `desktop.update.v1`.
- 006 is the temporary end. Its README
  opens in Notepad, as in 0.5.0, and is
  saved under `desktop.text.v1`.
- From 003 on, File Explorer and the
  games are only in the taskbar's menu
  (`Volume.icons`).
- Fly Sweeper no longer fills
  `C:\FLY.JAR` (`desktop.caught.v1` is
  gone). Traps look like flypaper, and
  too many of them next to a number is
  pointed out (`Board.crowded`).
- With one icon on the desktop, a shooed
  fly changes sides (`Station.lean`).
- With Reduce Motion the restart still
  takes its few seconds: nothing moves
  but the bar.

What 0.8.0 changes, from the playtest
of 0.7.0 (15):

- 006 is a level: the robot by the clock
  (`Tray`, `RobotView`) wants the key at
  the end of `C:\LICENSE.TXT`
  (`License`). `Volume.opens` checks it,
  `Station.enter` saves it.
- `Station.heed` keeps the balloon and
  the red dot (`Notice`).
- 007 is the temporary end. The robot
  only complains there.
- Looking at a fly in Fly Sweeper ends
  the game (`Board.hit`).
- 0.8.1: the first win in Fly Sweeper
  puts a second fly (`ScreenID.gnat`) in
  the jar (`desktop.champion.v1`, name
  in `desktop.gnat.v1`). Properties
  says where a fly is from
  (`ScreenID.source`). Flag marks a
  square (`Board.marks`). `Sleuth` no
  longer counts on knowing how many
  flies there are.
- Notepad in the taskbar's menu opens
  its own page (`ScreenID.notes`), not
  the README.
- The README's saved text goes with its
  level. It has a new key: 0.7.0's text
  on 006 would hide the clue there.
- After the restart, flies lift the dark
  screen away (`ScreenID.reveal`).

What 0.9.0 changes, from the playtest
of 0.8.0 (16):

- Several windows: `Station.panes`
  (`Pane`, back to front), one a program
  (`ScreenID.app`). `Station.page` is
  still the front window's page, or the
  desktop's. `Sheet` draws each, `Tabs`
  their taskbar buttons
  (`Station+Panes.swift`).
- 007 is a level: the free antivirus
  (`ScreenID.quack`) on the desktop.
  Finish saves `desktop.infected.v1` and
  opens `Volume.popups` (`PopupView`).
  The flies carry three off
  (`Station.loot`), the player closes
  six, and `Station.relieve` saves
  `desktop.cured.v1` and starts 008.
- A relaunch on 007 finds the six
  windows the flies leave.
- 008 is the temporary end. The README
  and the robot say the antivirus is
  still installed.
- Fly Sweeper: no trap count, squares
  that look raised (`Tile`), and a
  description that promises less.

What 0.10.0 changes, from the playtest
of 0.9.0 (17):

- A window for each file
  (`ScreenID.app` is the file itself),
  so Notepad keeps a text a file
  (`Station.texts`).
- Minimize: `Pane.folded`. A tap on a
  taskbar button sets `Station.offered`,
  and `Taskbar` shows Restore or Bring
  forward (`Station.lift`), Minimize
  (`fold`) and Close (`shut`).
- Title bars have an X, and a minimize
  button once the taskbar is installed
  (the `foldable` environment value).
- 005 starts with windows left open
  (`Station.strew`), and the update
  refuses until all are closed
  (`ScreenID.hectic`).
- The disk adds up (`Facts.swift`):
  64 MB, installed programs and the
  desktop count, text files weigh their
  letters.
- Desktop icons sit in cells of one
  size, the product key's box is as wide
  as the page, the fly holds still
  through the restart, and the robot
  sits in the clock's box.

What 0.10.1 fixes:

- Closing a completed installer with X
  or the taskbar's Close saves the same
  progress as Finish. Closing before
  completion still cancels. Unit tests
  cover the Recycle Bin save and both
  Close paths; the playthrough uses X
  on its final page.

What 0.10.2 changes:

- Each installed program has a folder
  and EXE in the live programs folder
  (`Models/Installs.swift`). Existing
  receipts determine which ones appear,
  including the antivirus on 007.
- The EXEs take up the installed space
  instead of adding it a second time.
  Setup files and History are unchanged.
- Opening an earned tool runs it, while
  the taskbar and antivirus EXEs open
  for inspection. No uninstall action
  yet: 008 still awaits its design.
- Model and playthrough regressions cover
  presence, paths, opening, cancellation
  and reload; iOS CI and a device check
  are still needed.

What 0.10.3 changes, from the playtest
of 0.10.0:

- 005 no longer leaves Fly Sweeper open
  (`Station.strew`): a player took the
  game under way for the puzzle. File
  Explorer and the minimized Recycle Bin
  stay.
- The antivirus is `FREE ANTIVIRUS.EXE`,
  with a space. Desktop names no longer
  need a place to break after an
  underscore (`Station.tag` is gone).
- Every README is read-only. Notepad
  changes only its own page
  (`Station.edits`). `Volume.hint` is
  gone. `desktop.words.v1` is no longer
  read, only cleared by Start Over.
- The X was measured on a screenshot of
  0.10.0: centred in its button and in
  the title bar, to half a pixel.
  Nothing to change.

What 0.10.4 changes, from the
maintainer's look at 0.10.2's programs
folder:

- Installers are on the desktop, left by
  the flies: `TASKBAR.EXE` on 002,
  `RECYCLE.EXE` on 003 and `SWEEPER.EXE`
  on 004 (`Volume.icons`). Each is gone
  on the next level, so none can run
  twice and the "already installed"
  messages are gone.
- The live programs folder holds only
  installed programs, a folder each. On
  002 that is `File Explorer` alone.
- 002: the installer still cannot find
  `C:\Program Files`. The player opens
  File Explorer to look, renames the
  folder there and runs the installer
  from the desktop again.
- 004: Restore puts `SWEEPER.EXE` back
  on the desktop. The Recycle Bin names
  "Desktop" as its original location.
- History keeps each level's wallpaper,
  README and `SOLUTION.TXT`, and nothing
  else: no installer and no copy of the
  programs folder.
- `TASKBAR.EXE` in its folder, and the
  installed `ANTIVIRUS.EXE`, answer that
  they are already running. Those two
  `ScreenID`s are the messages.
- A message with OK goes back to what
  it opened over (`Station.mark`), the
  desktop included.
- The disk no longer counts used
  installers.
- Not built or run yet when this was
  written: CI and a device check are
  still needed. Watch on a phone:
  whether three icons fit the desktop
  of 002 and 004 at large text sizes,
  and whether a fresh tester connects
  the error on 002 to the folder in
  File Explorer.

What 0.11.0 adds, level 008:

- 008 is a level. `PAINT.EXE`
  (`ScreenID.easel`) is on the desktop
  and refuses (`ScreenID.unset`) while
  the clock shows `--:--`
  (`Volume.stopped`).
- From 008 on the taskbar's clock is a
  button (`Volume.haunted`) that opens
  the Clock Wizard (`MageView`,
  `ScreenID.mage`). His four questions
  and their answers are in
  `Models/Lessons.swift`.
  `Station.answer` judges a pick: a
  wrong one opens `ScreenID.flunk`, the
  last right one saves
  `desktop.clock.v1` and opens
  `ScreenID.adept`.
- Paint then installs as usual. Finish
  saves `desktop.paint.v1` and starts
  009 (`ScreenID.drift`).
- 009 is the temporary end, with Paint
  in the taskbar's menu and in the
  programs folder (`Install.paint`).
  `PaintView` draws `Sketch`, 12 by 12
  squares, kept in `Station.sketch` and
  never saved.
- `C:\History\008` keeps a rainy
  wallpaper (`Rain`), the README and a
  `SOLUTION.TXT`.
- The robot calls the wizard a dialog
  box on 008, and on 009 no longer says
  the antivirus has to be uninstalled.
- `Key` takes a name that is never
  translated (`Key(text:)`), for the
  folder names among the answers.
- `Volume`'s preview states moved to
  `Models/States.swift`.
- Checked so far: the unit tests for the
  models and `Station`, run on Linux
  with stand-ins for SwiftUI. Views, UI
  tests and snapshots only run in CI.
  Nothing in 0.11.0 has been played on
  an iPhone yet.

What 0.11.1 changes, from the playtest
of 0.11.0 on the phone:

- The level's badge opens a list of the
  levels reached (`LevelsView`,
  `ScreenID.levels`; `.revisit` pictures
  it from a level gone back to).
  `Station.visit` goes to one
  (`Station+Levels.swift`). An earlier
  level plays as first found
  (`Volume.past`) while the game itself
  waits in `Station.parked`. It saves
  nothing (`Station.log`, `climb`) but
  what every level shares
  (`Volume.adopt`: the flies, their
  names, Notepad's page) and the level
  the player is on (`desktop.level.v1`).
  Solving it leads on to the next, and
  from the one before the last reached,
  back into the game as it was left.
- Start Over is at the foot of that
  list and asks twice (`ScreenID.reset`,
  then `.erase`). On 001 with nothing
  solved the badge does nothing.
- `C:\History` is gone, with every
  `SOLUTION.TXT`, the wallpaper
  pictures and their 40 `ScreenID`s.
- `C:\TEMP` (`ScreenID.temp`) arrives
  on 003 and holds `~SWARM.TMP`. On 004
  the Recycle Bin shows
  `C:\TEMP\SWEEPER.EXE`
  (`Volume.origin`), Restore puts the
  setup back there (`ScreenID.found`)
  and it runs from File Explorer. The
  folder is empty from 005 on.
- 006: the key is the robot's, and it
  activates the robot. The flies have
  hidden it, not eaten a sticker; the
  license's sections 20 and 22 say the
  same. OK sits beside the field and is
  off while nothing is typed
  (`Station.keyless`).
- The key was `FL1ES-4TE7H-…`, which
  read "flies ate the key label off".
  It is now
  `FL1ES-H1D7H-3K3Y1-N7H3L-1C3NS`,
  "flies hid the key in the licens".
  The agent's own choice, made to match
  the new copy; not a maintainer
  decision.
- Magic 101 has three questions. The
  planet opener is gone.
- An installer's last page keeps the
  full bar where "Finish to save
  changes." was, so the window keeps
  its height.
- The first Fly Sweeper win says one of
  the flies did not get away, and does
  not name `FLY.JAR`. The support page
  no longer says where that fly goes.
- 005's README adds that the flies
  opened some programs and left them
  open.
- Checked so far: the unit tests for the
  models and `Station`, run on Linux
  with stand-ins for SwiftUI. Views, UI
  tests and snapshots only run in CI.
  Nothing in 0.11.1 has been played on
  an iPhone yet.

What 0.12.0 adds, level 009:

- 009 is a level. Until the robot is out
  (`Volume.captive`) there is fog
  (`Wallpaper`), `Panel` titles every
  window "Help", the robot is missing
  (`staffed`), and `SCREEN SAVER.EXE`
  answers "Cannot proceed."
  (`ScreenID.refused`).
- The virus on the taskbar
  (`Station.seized`) opens a terminal
  (`TerminalView`). The tap itself saves
  `desktop.menu.v1`, so closing the
  terminal early loses nothing. Help is
  then in the menu (`Volume.guided`).
- `HelpView` leads to `QUARANTINE`, in the
  antivirus's folder. `ROBOT.EXE` sits
  there and not in its own folder, and
  opens a message with Properties
  (`ScreenID.jailed`, `DossierView`).
  `Station.release` saves
  `desktop.rescued.v1`.
- The wizard has a page of his own for
  009 (`ScreenID.tock`).
- The screen saver (`SaverView`,
  `Station+Saver.swift`) lies over the
  desktop (`Station.asleep`) and is no
  window. Finish saves
  `desktop.saver.v1` and starts 010.
- 010 is the temporary end
  (`ScreenID.tenth`), with the dining
  room. New pictures: `Fog`, `Clearing`,
  `Cake` (its stars are `Twinkle` and
  `Glint`), `Virus`, `Book`, `Prompt` and
  `Saver`.
- Chosen while building, for the
  maintainer to confirm on the phone: all
  the words, the windmills being gone
  once the fog lifts, the level list being
  titled "Help" on 009 like any window,
  and the box working at once, without OK
  (changed in 0.12.2: it waits for OK).
- Checked so far: the unit tests for the
  models and `Station`, run on Linux with
  stand-ins for SwiftUI. Views, UI tests
  and snapshots only run in CI. Nothing
  in 0.12.0 has been played on an iPhone.

What 0.12.1 changes, from the maintainer
playing 0.12.0 on 2026-12-30:

- Level changes are quicker (0.8 s, from
  1.3 or more) and lighter. Leaving 009
  was the worst: each of 12 strips drew
  the whole scene and the unseen fog, and
  the game was drawn again 25 times a
  second. Now `Wallpaper.flat` draws the
  old scene once and `SwarmView` moves
  pieces of it on a clock of its own.
  The cause is read from the code; it
  was not measured on a phone.
- 009's README no longer says that nobody
  has complained.
- An installer keeps the height of its
  first page (`ScreenID.opener`), its
  last button at the foot.
- `EXPLORER.EXE` says it is already
  running, like the taskbar's file.
- The clock keeps the room of a wide time
  (`Station.wide`), so the robot stays
  put on 008 and at ten o'clock.
- The screen saver's files are both
  `SCREEN SAVER.EXE`, two words.

What 0.12.2 changes, from the maintainer
playing 0.12.1 on 2026-12-31:

- The list of levels is a grid of nine to
  a page (`LevelsView`, `Thumb`), each
  with a small picture once solved. No
  gold stars. It opens on the page of the
  level in play (`Station.album`).
  `ScreenID.gallery` and `.annex` picture
  the two pages on 010.
- Chosen while building, to confirm on
  the phone: the level reached but not
  solved is there with a question mark,
  as it must be possible to go back to
  it, and later ones are empty places
  with no number.
- Level changes were better but flat. A
  fly now pushes each strip, one strip
  after another from the top, slow then
  fast, with a shadow behind it
  (`SwarmView`). They take 1 s, and 1.6 s
  into 010, where the room is dark until
  the chandelier lights it (`Lights`).
  The clock waits for the first frames,
  which are the slowest
  (`Pace`), and the level begins when
  that same clock says the change is
  drawn to the end (`Station.glided`).
  Not measured on a phone.
- The taskbar's menu and the programs
  folder are sorted by name. Help is
  sorted with the rest.
- On 009, Quarantined waits for OK
  (`Station.pardon`, `release`).

What 0.12.3 changes, from the maintainer
playing 0.12.2 on 2026-12-31:

- The list of levels shows the picture of
  every level reached, with no question
  mark.
- The level change is the original one
  again: ragged strips, and 18 flies in
  waves. 0.12.2's pushed strips ended
  abruptly, and are gone, as is 010's dark
  room. It takes 1 s, drawn on every frame
  (`Station.flown`), and the level still
  waits for it to be drawn to the end.
- 009 to 010 still lagged. 010's room was
  1,133 vector shapes, and its stars two
  more layers of them, worked out at full
  size as the flies set off. They are now
  the same pixels in small PNGs, and the
  stars hold still until the flies have
  gone. The cause is read from the files,
  not measured on a phone. If it is
  smoother, the other scenes could follow:
  `Rain` is next, with 392 shapes.
- The taskbar hides while the keyboard is
  up (`Station.keyed`). OK is under the
  key's field again, and neither scrolls
  (`Panel.foot`).
- Every window paged through keeps one
  height (`ScreenID.course`, `Steady`):
  the clock's wizard, the robot's key and
  Start Over. Installers already did. The
  robot's activation is a window of its
  own and has its own height.

What 0.13.0 changes, agreed with the
maintainer on 2027-01-02:

- A solved level is visited, not played
  again: today's computer on its
  desktop, with its README
  (`Volume.away`, `spot`). What the level
  in play needs works from any desktop.
- A mark beside the badge says Solved,
  and offers Play Again and All Levels
  (`Station.tag`, `Tag`). Play Again is
  the replay of before, which saves
  nothing (`Station.replay`).
- In a replay the mark says Replay and
  offers Stop Replay (`resume`). The
  list says which level is played
  again, locks the later ones, and asks
  before stopping to go to one
  (`depart`).
- Solved levels have a check in the
  list.
- The flies carry off the desktop the
  player was on, not always the one
  before (`Station.left`).
- `desktop.desk.v1` saves the solved
  level visited. `desktop.level.v1`
  still saves the one played again.
- [PR #49](https://github.com/Gastly92/program-flies/pull/49)
  asked before restarting a replay from
  the list. A replay now starts only
  from Play Again, so a tap in the list
  no longer restarts one. Whether to
  close it is the maintainer's call.

Not checked on a phone: all of 0.13.0.
Watch whether the mark reads as a button,
whether it fits beside the badge at
large text sizes, and whether a tester
finds the way out of a replay.

What 0.14.0 adds, as
[agreed](ideas/level-010.md):

- 010's README says a present waits
  where everything started. While 010 is
  in play, a visit to 001 finds
  `SOLITAIRE.EXE` on its desktop
  (`Volume.gifted`). Its setup ends the
  level from there, and 011 comes up.
- The Clock Wizard remembers nothing of
  001, on 010 and when visited there
  (`hazy`, `vague`).
- 011 is the temporary end: the dining
  room the morning after (`Morning`).
- From 011 the menu has Games, which
  shows Fly Sweeper and Solitaire in its
  place, with a line back
  (`Station.grouped`, `Volume.games`).
- Solitaire (`Solitaire`, `Card`,
  `SolitaireView`): draw one, any number
  of passes. A tap picks a place and
  the next says where its cards go. A
  pile moves as much of its run as fits.
- `Solitaire.deals` lists 128 shuffles.
  Each was played to a win with the
  app's own tap rules before it was
  listed. `CardsTests` checks the
  shuffle against that solver's, and
  plays one deal to the end. A new
  shuffle or rule needs the list made
  again.
- The game is saved after every tap
  (`desktop.deck.v1`, as JSON), also in
  a replay. The first win puts
  `FLY_003.EXE` in the jar
  (`desktop.ace.v1`, its name in
  `desktop.moth.v1`).
- `desktop.solitaire.v1` is 010's
  receipt.

Not checked on a phone: all of 0.14.0.
Watch whether a tester reads "where
everything started" as 001 and finds the
list, whether the cards are big enough
to tap and to read, above all in a long
pile and at large text sizes, whether
tap-then-tap is found without help, and
whether Games reads as a group.

Known limits of 0.14.0: no undo, no
double tap to send a card home, and a
won game ends without an animation.

## Open decisions

### The next level

- [x] **D15: what 010 is.** Decided
  2027-01-02: a present on 001, found
  through the list of levels. It
  installs Solitaire. See
  [the level](ideas/level-010.md).
- [x] **D16: visiting and replaying.**
  Decided 2027-01-02: the list visits a
  solved level, and playing it again is
  a choice made there. Built in 0.13.0.
- [x] **D17: Start Over.** Decided
  2027-01-02: it is for testing, and
  goes before the game ships.
- [ ] **D18: what 011 is.** Open. Ideas
  are in [the level](ideas/level-010.md),
  "After it".

- [x] **D10: what 009 is.** Decided
  2026-12-30: every window's title is
  wrong, Setup says only "Cannot
  proceed", and the README hints
  vaguely. See
  [the level](ideas/level-009.md).
- [x] **D11: what Help does on 009.**
  Decided 2026-12-30: it leads to the
  robot, whom the antivirus has put in
  quarantine. The wizard stays in his
  clock and has noticed nothing. See
  [the level](ideas/level-009.md).
- [x] **D12: how he gets out.** Decided
  2026-12-30: his Properties has silly
  entries and a Quarantined checkbox to
  untick. Not chosen: Restore, Cut and
  Paste, the antivirus's window, a ZIP.
- [x] **D13: what 009 installs.** Decided
  2026-12-30: a screen saver. Opening it
  starts it, with no settings, and it
  starts by itself after a minute
  without a touch. The app leaves the
  phone's lock alone, for a
  [later level](ideas/stay-awake.md).
- [x] **D14: 010's wallpaper.** Decided
  2026-12-30: no more windmills after the
  fog. A birthday cake in a dining room,
  with a fancy chandelier. One window
  stretches across the wall, with
  twinkling stars and a neon moon. A
  portrait of a fly there was rejected.

### 0.11.0 on the phone

The maintainer played 0.11.0 on iPhone
on 2026-12-28. Everything asked for and
decided then is built in 0.11.1 (see
above). The decisions, all made that
day:

- [x] **D1: revisit levels.** The badge
  lists every level reached. A tap goes
  straight there, back or forward, and
  asks nothing. Start Over is the only
  thing that clears the save, and
  confirms twice.
- [x] **D2: a harder 004.** 002 stays.
  The Recycle Bin shows the full path
  Fly Sweeper's setup came from, and
  Restore returns it there.
- [x] **D3: the robot on 006.** The key
  is the robot's and activates it.
- [x] **D4: the planet question.**
  Dropped: three questions.
- [x] **D5: Paint upgrades.** A
  direction, with no clue that only
  color carries. See
  [the idea](ideas/paint-upgrades.md).
  No level designed.
- [x] **D6: drop `C:\History`.**
  Removed. A later puzzle that needs an
  old file gets it put on the disk
  then.
- [x] **D7: what a revisit shows.** The
  level as first found, unsolved and
  playable; a solved level has a gold
  star in the list (since 0.12.2, its
  picture). What a replay keeps is D9.
- [x] **D8: `C:\TEMP`.** The name, and
  the folder from 003 on, empty from
  005.
- [x] **D9: what a replay keeps.** A:
  share the flies and the notes only.
  A fly caught, a fly's name and
  Notepad's page changed on a replay
  stay changed everywhere. The replay's
  puzzle progress (a rename, a delete,
  an install) is dropped on leaving,
  and the game itself is untouched.
  This is what 0.11.1 builds
  (`Volume.adopt`, `Station.log`,
  `Station.climb`). The maintainer
  answered on 2026-12-28 at 7:51 AM
  Pacific, in the reviewer's session;
  Dot relayed it
  [on PR #47](https://github.com/Gastly92/program-flies/pull/47#issuecomment-8155840540).
  Not chosen: B, a replay keeps
  nothing, and C, a save per level.

- [x] **008's design.** Decided
  2026-12-27 with the maintainer: the
  antivirus stays installed as the
  villain, 008 is an unrelated puzzle,
  the clock is unset, a wizard in the
  clock asks Magic 101, a wrong answer
  starts the quiz again, a pass sets the
  clock and makes a level 2 mage, and
  Paint then installs as normal. History
  puzzles come after the first ten
  levels. Built in 0.11.0.

- [x] **Where installers live.** They
  sat loose in the programs folder,
  beside the installed programs, and
  `TASKBAR.EXE` was there twice. Options
  weighed: a `C:\Setup` folder (002 gets
  harder, and 001 already has
  `SETUP.EXE`), installers that vanish
  once used, a `Setup` folder inside the
  programs folder, and the desktop.
  Decided 2026-12-27: the flies drop
  each installer on the desktop, and
  History keeps no installers and no
  copy of the programs folder. Built in
  0.10.4.

- [x] **README read-only.** From 006 on
  the README on the live desktop opened
  in Notepad and could be changed and
  saved, so a player could erase the
  level's clue. Decided 2026-12-27:
  read-only, as on 001 to 005. Writing
  is for `NOTES.TXT`. Built in 0.10.3.

## Next

Version 0.4.1 is on TestFlight as build
12. Playtest it on iPhone: whether a
fresh tester connects the full disk to
the temporary file, and finds Delete.
Nothing in 0.4.0 or 0.4.1 has been
checked on a physical iPhone yet.

Version 0.5.0 is on TestFlight as build
13. The maintainer played it on iPhone:
the path bar felt natural and 004
worked. Still to watch: whether a
fresh tester looks in the Recycle Bin
without help.

Version 0.6.0 is on TestFlight as build
14. The maintainer played it on iPhone:
two fair boards looked like bugs, hence
the warning about too many traps. No
level is to depend on the game.

Version 0.7.0 is on TestFlight as build
15. The maintainer played it on iPhone
and asked for a blank page in Notepad
and the flies after the restart.
`v0.7.0-build15` belongs on `90a55ae`:
its tag was refused as below.

Version 0.12.3 is on TestFlight as build
26. The maintainer's word after it, on
2027-01-01: "things are in a good spot
now". Nothing they asked for is waiting.
They did not go through the watch list
below, so it stays open.

010, the group in the fly's menu and
Solitaire are built in 0.14.0. Next:
play it on a phone, then choose 011
(D18).

Offer TestFlight after each merge and
upload only when authorized.

Open after 0.4.1:

- Build 12 has no git tag. The upload
  succeeded (run 50918545513), then
  `Tag the build` was refused: the
  commit changes workflow files and the
  job's token has no `workflows`
  permission. `v0.4.1-build12` belongs
  on `83240b8`. Every upload after a
  workflow change fails the same way,
  after uploading, until the template
  builds the fix in its
  `docs/CI-IMPROVEMENTS.md` (“The tag
  after an upload”). Until then, read a
  red TestFlight run's log for “Upload
  succeeded” before running it again: a
  re-run reuses the build number, which
  App Store Connect refuses.
- 010 is only the temporary end, and its
  puzzle is not designed. Its wallpaper
  asks a question to build on: whose
  birthday is it? Ideas wait in
  [docs/ideas](ideas/README.md), each
  with a status. Agree the design with
  the maintainer before building it.
- [PR #49](https://github.com/Gastly92/program-flies/pull/49)
  belongs to the contributor panquette,
  on a `codex/` branch. It asks before a
  replay with progress is restarted. Two
  things are left, and the conflict alone
  does not finish it:
  - An open
    [review finding](https://github.com/Gastly92/program-flies/pull/49#discussion_r5088066886).
    On 005 the player has to close the
    windows that start open. A restart
    after closing them still does not ask,
    so that progress is lost. It needs a
    fix, with tests for canceling and for
    restarting, and an untouched replay
    must not count as changed.
  - It conflicts with `main`, in the list
    of levels and elsewhere.
- Chosen while building 008, for the
  maintainer to confirm on the phone:
  the mage
  level shows only in the wizard's
  window, with no diploma file; Paint
  is 12 by 12 squares in three inks and
  is not saved; its installer and its
  program are both `PAINT.EXE`.
- Watch on a phone in 0.12.3: whether the
  key's field and OK are both in view over
  the keyboard on a small phone, and
  whether hiding the taskbar looks calm.
- Watch on a phone since 0.12.2: whether
  every level change looks smooth, 009 to
  010 above all, whether the list of
  levels fits a small phone without
  scrolling, and whether its pages swipe
  well.
- Watch on a phone in 0.12.0: whether a
  fresh tester taps the virus, opens
  Help and finds the folder, whether the
  terminal is slow enough to notice,
  whether the fog leaves the icons easy
  to read, and whether the screen saver
  starts by itself after a minute, but
  not while typing or scrolling.
- Watch on a phone in 0.11.1: whether
  the list of levels fits and scrolls
  at large text sizes with all nine,
  whether OK beside the key's field
  stays in reach with the keyboard up,
  whether an installer's window keeps
  its height on its last page, and
  whether a fresh tester finds
  `C:\TEMP` on 003 and again on 004.
- Watch on a phone: whether a fresh
  tester taps the clock without help,
  whether painting with a finger feels
  right inside the window, and whether
  Paint's window fits small phones at
  large text sizes.

## Still pending — blind playtest

Use TestFlight with a fresh tester when
one is available. Keep this checklist
out of their briefing.

1. Watch without coaching. Can they tell
   which level they are on, discover how
   to open setup, recognize the change to
   002 and find the old files?
2. Then check single versus double taps,
   cancel and retry, relaunch around Finish
   and recovery after the transition.
   Verify the archived wallpaper, files
   and solution. Opening the old installer
   must leave the live desktop intact.
3. Check offline play, sound off, larger
   text, VoiceOver and Reduce Motion.
   Record the build, device, hesitation
   points and anything still untested.

## Regression checks

- Keep game state outside SwiftUI.
  `Station` saves `desktop.explorer.v1`
  before the animation. `Volume` uses it
  to unlock File Explorer.
  Preserve that receipt across updates.
  The same goes for `desktop.programs.v1`
  (the folder’s name, saved on Rename)
  and `desktop.taskbar.v1` (saved on
  Finish, before the animation),
  `desktop.swept.v1`, `desktop.bin.v1`,
  `desktop.restored.v1`,
  `desktop.sweeper.v1`,
  `desktop.update.v1`,
  `desktop.notes.v1`,
  `desktop.unlocked.v1`,
  `desktop.robot.v1`,
  `desktop.infected.v1`,
  `desktop.cured.v1`,
  `desktop.clock.v1`,
  `desktop.paint.v1`,
  `desktop.menu.v1`,
  `desktop.rescued.v1`,
  `desktop.saver.v1`,
  `desktop.solitaire.v1`,
  `desktop.ace.v1`, `desktop.moth.v1`,
  `desktop.deck.v1` (Solitaire's game
  under way),
  `desktop.level.v1` (the earlier level
  being played again, if one is) and
  `desktop.desk.v1` (the solved level
  being visited, if one is).
- Keep Night Shift saves separate. Preserve
  the old keys and seed recipe. An upgrade
  from either prototype save state starts
  at 001 exactly once. Never reset a player
  who already reached 002.
- Test relaunch before Finish, during the
  transition and after it. Repeated Finish
  cannot duplicate a tool or skip a level.
  Test offline play.
  When variants appear, test two fixed
  seeds and recovery across updates.
- On 002, relaunch between Rename and
  the installer: the new name is still
  there and the level is still 002.
- Play a level again, solve it and
  relaunch: the game itself is where it
  was left, and only the flies, their
  names and Notepad's page carried
  over. Visit a solved level and
  relaunch: the same desktop, and the
  game unchanged. Start Over, confirmed
  twice, is the only thing that erases a
  save.
- Exercise the full path in UI tests.
  Cover each visible state in snapshots
  and localization. Freeze animation for
  deterministic captures. Keep all lint,
  coverage and CI gates. Update screenshots
  and support copy with the playable build.
