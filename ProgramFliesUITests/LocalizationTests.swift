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
  /// screen does (`AppLaunch.reset`), so
  /// none needs a launch of its own.
  @MainActor
  func testEveryScreen() {
    LocalizationCheck(
      systemIDs: ["path", "clock"],
      userText: [
        "Program Flies", "History",
        "README.TXT", "WALLPAPER.BMP",
        "SETUP.EXE", "TASKBAR.EXE",
        "SOLUTION.TXT", "FLY.EXE",
        "FLY.JAR", "~SWARM.TMP",
        "RECYCLE.EXE", "zzZzzzZZzzzzZzz",
        "Program Files", "C:",
      ]
    ).run(ScreenID.allCases, launch: launch)
  }
}
