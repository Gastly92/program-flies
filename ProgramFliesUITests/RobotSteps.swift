import XCTest

extension InstallTests {
  /// 006: the robot refuses a wrong key.
  /// The right one is copied from the end
  /// of the license and pasted. Then the
  /// robot is activated. With nothing
  /// typed, OK is off. The taskbar makes
  /// room for the keyboard, and OK stays
  /// in view under the field.
  @MainActor
  func unlock(_ app: App) {
    let field = app.textFields["key"]
    let fly = app.button("fly")
    app.button("robot").tap()
    XCTAssertTrue(field.appears())
    XCTAssertFalse(
      app.button("enter").isEnabled
    )
    field.tap()
    field.typeText("x")
    XCTAssertTrue(
      fly.waitForNonExistence(timeout: 5)
    )
    XCTAssertTrue(
      app.button("enter").isHittable
    )
    app.button("enter").tap()
    let wrong = app.text(
      "That is not it. I checked twice."
    )
    XCTAssertTrue(wrong.appears())
    app.button("close").tap()
    XCTAssertTrue(fly.appears())
    fly.tap()
    app.button("launch-root").tap()
    app.button("deed").tap()
    let key = "FL1ES-H1D7H-3K3Y1-N7H3L-1C3NS"
    copy(key, from: app)
    app.button("robot").tap()
    XCTAssertTrue(field.appears())
    field.tap()
    field.typeText(
      XCUIKeyboardKey.delete.rawValue
    )
    field.press(forDuration: 1.2)
    let paste = app.menuItems["Paste"]
    XCTAssertTrue(paste.appears())
    paste.tap()
    let typed = field.value as? String ?? ""
    XCTAssertTrue(typed.contains(key), typed)
    app.button("enter").tap()
    let install = app.button("Activate")
    XCTAssertTrue(install.appears())
    install.tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
  }

  /// Scrolls down to a text and copies it
  /// from the menu a hold opens.
  @MainActor
  private func copy(
    _ words: String, from app: App
  ) {
    let line = app.text(words)
    XCTAssertTrue(line.appears())
    for _ in 1...20 where !line.isHittable {
      app.swipeUp()
    }
    line.press(forDuration: 1.2)
    let copy = app.button("Copy")
    XCTAssertTrue(copy.appears())
    copy.tap()
  }

  /// 007: the balloon opens the robot,
  /// which has something to say.
  @MainActor
  func chat(_ app: App) {
    let balloon = app.button("balloon")
    XCTAssertTrue(balloon.appears())
    balloon.tap()
    let words = app.text("""
      There are FLIES in this computer. \
      This is not in my manual.
      """)
    XCTAssertTrue(words.appears())
    app.button("OK").tap()
    XCTAssertFalse(balloon.exists)
  }
}
