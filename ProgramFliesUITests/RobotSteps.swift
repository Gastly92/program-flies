import XCTest

extension InstallTests {
  /// 006: the robot refuses a wrong key.
  /// The right one is copied from the end
  /// of the license and pasted. Then the
  /// robot installs.
  @MainActor
  func unlock(_ app: App) {
    let field = app.textFields["key"]
    app.button("robot").tap()
    XCTAssertTrue(field.appears())
    field.tap()
    field.typeText("x")
    app.button("OK").tap()
    let wrong = app.text(
      "That is not it. I checked twice."
    )
    XCTAssertTrue(wrong.appears())
    app.button("close").tap()
    app.button("fly").tap()
    app.button("launch-root").tap()
    app.button("deed").tap()
    let key = "FL1ES-4TE7H-3K3YL-4B3L0-FFTH3"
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
    app.button("OK").tap()
    let install = app.button("Install")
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
    let copy = app.menuItems["Copy"]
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
