import XCTest

/// A jump opens a screen afresh
/// (`AppLaunch.reset`), whatever was done
/// on the one before. Strict: a jump that
/// fails, fails here (`app.jump`), with no
/// launch in its place.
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
    app.jump(to: .note)
    XCTAssertTrue(app.text(hint).appears())
  }
}
