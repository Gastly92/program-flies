import XCTest

extension InstallTests {
  /// 005: restarting from the taskbar's
  /// menu installs Notepad, and 006
  /// begins.
  @MainActor
  func update(_ app: App) {
    app.button("fly").tap()
    let restart = app.button("update")
    XCTAssertTrue(restart.appears())
    restart.tap()
    let note = app.button("finale")
    XCTAssertTrue(note.appears())
    XCTAssertFalse(restart.exists)
  }

  /// 006: Notepad saves what is typed in
  /// the README, and shows it again.
  @MainActor
  func write(_ app: App) {
    let note = app.button("finale")
    note.tap()
    let save = app.button("Save")
    XCTAssertTrue(save.appears())
    XCTAssertFalse(save.isEnabled)
    let field = app
      .descendants(matching: .any)
      .matching(identifier: "text")
      .firstMatch
    field.tap()
    field.typeText("zz")
    XCTAssertTrue(save.isEnabled)
    save.tap()
    XCTAssertFalse(save.isEnabled)
    app.button("close").tap()
    note.tap()
    XCTAssertTrue(field.appears())
    let words = field.value as? String
    XCTAssertEqual(
      words?.contains("zz"), true
    )
    app.button("close").tap()
  }
}
