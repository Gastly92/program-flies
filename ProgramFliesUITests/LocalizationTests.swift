import XCTest

final class LocalizationTests: XCTestCase {
  /// Paths, the clock and the folder the
  /// player renames are never translated.
  @MainActor
  func testEveryScreen() {
    LocalizationCheck(
      systemIDs: ["path", "clock"],
      userText: ["Program Flies"]
    ).run(ScreenID.allCases)
  }
}
