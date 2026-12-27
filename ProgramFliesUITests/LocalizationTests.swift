import ScreenTests
import XCTest

/// Every screen's visible text is
/// translatable (the template's shared
/// `LocalizationCheck`).
final class LocalizationTests: XCTestCase {
  /// Launches on `screen` with `arguments`.
  @MainActor
  private func launch(
    _ screen: ScreenID,
    _ arguments: [String]
  ) -> App {
    App.start(
      screen: screen,
      arguments: arguments
    )
  }

  /// Paths, the clock and file names are
  /// never translated. One launch for every
  /// screen, jumping between them: a jump
  /// opens the game as a launch on that
  /// screen does (`AppLaunch.reset`). The
  /// menu goes last: over it, a tap on the
  /// jump toggle opened no jumps on CI (its
  /// scrim closes it on a tap anywhere),
  /// so no jump can leave it.
  @MainActor
  func testEveryScreen() {
    let screens = ScreenID.allCases.filter {
      $0 != .menu
    } + [.menu]
    LocalizationCheck(
      systemIDs: ["path", "clock"],
      userText: [
        "Program Flies", "History",
        "README.TXT", "WALLPAPER.BMP",
        "SETUP.EXE", "TASKBAR.EXE",
        "SOLUTION.TXT", "FLY_001.EXE",
        "FLY_002.EXE", "FLY.JAR",
        "~SWARM.TMP",
        "RECYCLE.EXE", "SWEEPER.EXE",
        "LICENSE.TXT", "NOTES.TXT",
        "FREE_ANTIVIRUS.EXE",
        // On the desktop, where it may
        // break after the underscore.
        "FREE_\u{200B}ANTIVIRUS.EXE",
        "FL1ES-4TE7H-3K3YL-4B3L0-FFTH3",
        "zzZzzzZZzzzzZzz",
        "Program Files", "C:",
        "File Explorer", "EXPLORER.EXE",
        "Taskbar", "Recycle Bin", "BIN.EXE",
        "Fly Sweeper", "FLYSWEEPER.EXE",
        "Notepad", "NOTEPAD.EXE",
        "Robot", "ROBOT.EXE",
        "TotallySafe Antivirus",
        "ANTIVIRUS.EXE",
      ]
    ).run(screens, launch: launch)
  }
}
