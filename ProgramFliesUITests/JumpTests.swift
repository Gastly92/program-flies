import XCTest

/// A jump opens a screen afresh
/// (`AppLaunch.reset`), whatever was done
/// on the one before.
final class JumpTests: XCTestCase {
  @MainActor
  func testJumpStartsAfresh() {
    let hint =
      "Some things are worth clicking twice."
    let app = App.show(.note)
    XCTAssertTrue(app.text(hint).appears())
    app.button("close").tap()
    XCTAssertTrue(
      app.text(hint)
        .waitForNonExistence(timeout: 5)
    )
    let again = App.show(.note)
    XCTAssertTrue(again.text(hint).appears())
  }
}
