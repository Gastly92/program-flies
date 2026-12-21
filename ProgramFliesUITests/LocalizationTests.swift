import XCTest

final class LocalizationTests: XCTestCase {
  /// Paths, the clock and file names are
  /// never translated.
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
    ).run(ScreenID.allCases)
  }
}
