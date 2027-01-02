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
  case menu, rename, denied
  case fault, upgrade, fitting, fitted
  case scatter
  // 002 with the fly held: the ring.
  case pest
  // Properties of a read-only folder.
  case facts
  // C:\FLY.JAR, once the fly is caught.
  case jar
  // Level 003.
  case third, closing, start
  // 003: C:\TEMP, the flies' temporary
  // file in it, the full disk and the
  // Recycle Bin.
  case temp, junk, confirm, drive, full
  case bin, binning, binned, sweep
  // Level 004: the Recycle Bin holds
  // Fly Sweeper's setup until Restore
  // puts it back in C:\TEMP.
  case fourth, tidy, trash, lost
  case emptied, found
  case sweeper, loading, loaded, flurry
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
  // Level 007: the robot, activated, and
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
  // Level 008: the clock has stopped,
  // and Paint's setup will not run
  // without the time.
  case squall, eighth, tardy
  case easel, unset, priming, primed
  // The wizard in the clock, his Magic
  // 101, a wrong answer and a pass.
  case mage, knock, naming
  case banish, flunk, adept
  // What the robot makes of him.
  case skeptic
  // Paint: a blank page and a drawing.
  case paint, doodle
  // Level 009: fog, "Help" on every
  // window, and a setup that will not
  // say why it stops.
  case drift, ninth, hush, refused
  // The virus menu's terminal, and the
  // fly's menu after it, with Help.
  case terminal, studio
  // Help: its contents, a blank page,
  // the one on flies, and the one that
  // matters, before and after.
  case help, void, myth, missing, settled
  // The wizard, who has noticed nothing.
  case tock
  // The robot in quarantine: its folder,
  // its file, its Properties, a box there
  // that ticks itself back, and the one
  // that waits for OK.
  case quarantine, jailed
  case dossier, retort, parole
  // The robot, free again.
  case thanks
  // The screen saver's setup.
  case snooze, dozing, dozed
  // Level 010: the screen saver, and
  // the menu.
  case lull, tenth, epilogue, vigil
  case saver, roster
  // 010: the wizard tries to remember
  // 001. A visit there finds a present:
  // Solitaire's setup. He is no wiser
  // there.
  case hazy, present, vague
  case gift, dealing, dealt
  // Level 011: the temporary end, and
  // the menu with its games in a group,
  // shut and open.
  case party, eleventh, coda
  case lineup, games
  // Solitaire: a new game, a pile picked
  // and a win. The jar, with the fly of
  // the first win.
  case cards, chosen, triumph, moth
  // Installed folders and executables.
  // Explorer's, the taskbar's and the
  // antivirus's only say they are already
  // running.
  case explorerDir, explorerExe
  case taskbarDir, taskbarExe
  case recycleDir, recycleExe
  case sweeperDir, sweeperExe
  case notepadDir, notepadExe
  case robotDir, robotExe
  case antivirusDir, antivirusExe
  case paintDir, paintExe
  case saverDir, saverExe
  case solitaireDir, solitaireExe
  // The level's badge: every level
  // reached, to go to, the list while a
  // level is played again, both pages on
  // 010, and Start Over, which asks
  // twice.
  case levels, revisit, gallery, annex
  case reset, erase
  // A solved level, visited: what its
  // mark offers. The same while one is
  // played again, and what a later level
  // asks then.
  case solved, replay, depart
}
