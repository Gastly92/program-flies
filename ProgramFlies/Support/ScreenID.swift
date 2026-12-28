/// Every screen (and screen state) in the
/// app. UI tests open each one directly with
/// `-uiTesting -showScreen <rawValue>` and
/// run the localization check on all of
/// them; snapshot tests show each one.
/// `ScreenHost` shows each case.
///
/// Also compiled into the UI test target
/// (see `project.yml`), so the tests always
/// loop over the full list. Adding a screen:
/// add a case here and show it in
/// `ScreenHost`; CI (`check-screens.sh`)
/// fails if a view in `Views/Screens/` isn't
/// shown there. `Sendable` is declared
/// here, as Swift needs, for UI tests'
/// screen jumps (`Jumpable`).
enum ScreenID: String, CaseIterable,
  Sendable {
  // Level 001.
  case desktop, note, setup
  case installing, ready, swarm
  // Level 002.
  case second, memo, root, programs
  case history, menu, rename, denied
  case fault, upgrade, fitting, fitted
  case scatter
  // 002 with the fly held: the ring.
  case pest
  // Properties of a read-only folder.
  case facts
  // C:\FLY.JAR, once the fly is caught.
  case jar
  // C:\History\001.
  case archive, original, picture
  case solution
  // Level 003.
  case third, closing, start
  // C:\History once it holds 002 too.
  case shelf
  // C:\History\002.
  case annals, dusk, copy, outcome
  // 003: the flies' temporary file, the
  // full disk and the Recycle Bin.
  case junk, confirm, drive, full
  case bin, binning, binned, sweep
  // Level 004: the Recycle Bin holds
  // Fly Sweeper's setup until Restore.
  case fourth, tidy, trash, lost
  case emptied
  case sweeper, loading, loaded, flurry
  // C:\History once it holds 003 too.
  case stacks
  // C:\History\003.
  case vault, midnight, hint, result
  // Level 005: an update waits in the
  // taskbar's menu, with windows left
  // open that it will not install over.
  case fifth, pending, hectic
  // A tap on a taskbar button: what it
  // offers for a minimized window.
  case stow
  // Fly Sweeper: a new board, one with
  // too many traps, one that is won and
  // one lost to a fly.
  case game, crowded, cleared, stung
  // The jar, with the fly of the first
  // win.
  case gnat
  // The taskbar's menu, with each program
  // installed by then.
  case tools
  // C:\History once it holds 004 too.
  case depot
  // C:\History\004.
  case cellar, sunrise, jotting
  case verdict
  // The computer restarts for the update.
  // Then the flies lift the dark away.
  case halting, booting, reveal
  // Level 006: Notepad, on a new page
  // and on one it saved.
  case sixth, mess, blank, notes, busy
  // C:\LICENSE.TXT, and the robot by the
  // clock that wants the key in it.
  case deed, robot, wrong, helper
  case wiring, wired, gale
  // The taskbar's menu, with Notepad.
  case suite
  // C:\History once it holds 005 too.
  case loft
  // C:\History\005.
  case larder, frost, notice, finding
  // Level 007: the robot, installed, and
  // a free antivirus on the desktop.
  case seventh, finale, chat
  case quack, dosing, dosed
  // Its pop-ups: two that close, one that
  // asks first, one with odd buttons, one
  // to scroll and one with no way out.
  case nag, plea, doubt, surely, maze
  case fine, stuck
  // The three the flies carry off.
  case loot, swag, haul
  // All nine at once, the six left with
  // the taskbar on its second set, and a
  // taskbar button tapped.
  case outbreak, pile, offer
  // What the robot makes of it.
  case alarm, tally
  // C:\History once it holds 006 too.
  case mound
  // C:\History\006.
  case attic, leaves, smudge, answer
  // Level 008: the clock has stopped,
  // and Paint's setup will not run
  // without the time.
  case squall, eighth, tardy
  case easel, unset, priming, primed
  // The wizard in the clock, his Magic
  // 101, a wrong answer and a pass.
  case mage, planet, knock, naming
  case banish, flunk, adept
  // What the robot makes of him.
  case skeptic
  // C:\History once it holds 007 too.
  case heap
  // C:\History\007.
  case garret, bloom, scrawl, reply
  // Level 009: the temporary end, with
  // Paint: a blank page and a drawing.
  case drift, ninth, epilogue, vigil
  case paint, doodle
  // The taskbar's menu, with Paint.
  case studio
  // C:\History once it holds 008 too.
  case trove
  // C:\History\008.
  case nook, drizzle, missive, upshot
  // Installed folders and executables.
  // The taskbar's and the antivirus's
  // only say they are already running.
  case explorerDir, explorerExe
  case taskbarDir, taskbarExe
  case recycleDir, recycleExe
  case sweeperDir, sweeperExe
  case notepadDir, notepadExe
  case robotDir, robotExe
  case antivirusDir, antivirusExe
  case paintDir, paintExe
  // Start over, from the level's badge.
  case reset
}
