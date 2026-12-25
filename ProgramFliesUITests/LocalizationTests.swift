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
        "SOLUTION.TXT", "FLY.EXE",
        "FLY.JAR", "~SWARM.TMP",
        "RECYCLE.EXE", "SWEEPER.EXE",
        "SAVER.EXE", "NOTES.TXT",
        "zzZzzzZZzzzzZzz",
        "Program Files", "C:",
      ]
    ).run(screens, launch: launch)
  }
}
