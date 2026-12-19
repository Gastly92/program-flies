import XCTest

final class LocalizationTests: XCTestCase {
  @MainActor
  func testEveryScreen() {
    LocalizationCheck().run(
      ScreenID.allCases
    )
  }
}
