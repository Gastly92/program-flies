import XCTest

extension InstallTests {
  /// 005: the update waits until every
  /// window left open is closed, the
  /// minimized one too. Then restarting
  /// from the taskbar's menu installs
  /// Notepad, and 006 begins.
  @MainActor
  func update(_ app: App) {
    let restart = app.button("update")
    app.button("fly").tap()
    XCTAssertTrue(restart.appears())
    restart.tap()
    let stop = app.text(
      "Close every window first."
    )
    XCTAssertTrue(stop.appears())
    app.button("OK").tap()
    app.button("close").tap()
    let bin = app.button("tab-trash")
    let lift = app.button("lift")
    bin.tap()
    XCTAssertEqual(lift.label, "Restore")
    lift.tap()
    let empty = app.text(
      "The Recycle Bin is empty."
    )
    XCTAssertTrue(empty.appears())
    app.button("minimize").tap()
    XCTAssertFalse(empty.exists)
    bin.tap()
    XCTAssertTrue(lift.appears())
    app.button("quit").tap()
    XCTAssertFalse(bin.exists)
    app.button("fly").tap()
    restart.tap()
    let note = app.button("mess")
    XCTAssertTrue(note.appears())
    XCTAssertFalse(restart.exists)
  }

  /// 006: Notepad saves what is typed in
  /// the README, and shows it again.
  @MainActor
  func write(_ app: App) {
    let note = app.button("mess")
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

  /// 006: Notepad itself starts on a blank
  /// page, saved as a file in C:\.
  @MainActor
  func scribble(_ app: App) {
    app.button("fly").tap()
    app.button("launch-notes").tap()
    let blank = app.text(
      "Untitled - Notepad"
    )
    XCTAssertTrue(blank.appears())
    let field = app
      .descendants(matching: .any)
      .matching(identifier: "text")
      .firstMatch
    field.tap()
    field.typeText("zz")
    app.button("Save").tap()
    let named = app.text(
      "NOTES.TXT - Notepad"
    )
    XCTAssertTrue(named.appears())
    app.button("Back").tap()
    let file = app.button("notes")
    XCTAssertTrue(file.appears())
  }
}
