import ScreenTests
import XCTest

/// A jump opens a screen afresh, within
/// the same launch (`AppLaunch.reset`),
/// whatever was done on the one before.
/// Strict: a jump that failed, with the
/// app launched again instead, fails here
/// (`App.jump`).
final class JumpTests: XCTestCase {
  /// The note closed, a jump to the same
  /// screen opens it again, and counts as
  /// one more jump.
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
    let again = App.jump(to: .note, in: app)
    XCTAssertTrue(again.text(hint).appears())
  }

  /// A launch isn't taken for a jump:
  /// with the app forgotten, `show`
  /// launches it again, as it does when
  /// a jump fails, and `App.jump` fails.
  /// Only that failure is expected: the
  /// count, back at 0, is checked apart
  /// from it, as proof of the launch.
  @MainActor
  func testLaunchIsNoJump() {
    let app = App.show(.desktop)
    ScreenJumping.forget()
    let shown = XCTExpectFailure(
      "A launch, no jump",
      failingBlock: {
        App.jump(to: .note, in: app)
      },
      issueMatcher: {
        $0.compactDescription
          .contains("No jump to note")
      }
    )
    XCTAssertEqual(shown.jumps, 0)
  }
}
