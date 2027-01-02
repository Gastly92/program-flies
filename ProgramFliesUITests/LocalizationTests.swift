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
        "Program Flies", "TEMP",
        "README.TXT",
        "SETUP.EXE", "TASKBAR.EXE",
        "FLY_001.EXE",
        "FLY_002.EXE", "FLY_003.EXE",
        "FLY.JAR",
        "~SWARM.TMP",
        "RECYCLE.EXE", "SWEEPER.EXE",
        "LICENSE.TXT", "NOTES.TXT",
        "FREE ANTIVIRUS.EXE",
        "FL1ES-H1D7H-3K3Y1-N7H3L-1C3NS",
        "zzZzzzZZzzzzZzz",
        "Program Files", "C:",
        "File Explorer", "EXPLORER.EXE",
        "Taskbar", "Recycle Bin",
        "Fly Sweeper",
        "Notepad", "NOTEPAD.EXE",
        "Robot", "ROBOT.EXE",
        "TotallySafe Antivirus",
        "ANTIVIRUS.EXE",
        "PAINT.EXE", "Paint",
        "Program Fleas",
        "SCREEN SAVER.EXE", "Screen Saver",
        "SOLITAIRE.EXE", "Solitaire",
        "QUARANTINE",
      ]
    ).run(screens, launch: launch)
  }
}
