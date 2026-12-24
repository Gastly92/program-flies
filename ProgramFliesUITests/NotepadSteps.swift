import XCTest

extension InstallTests {
  /// 004: Notepad's installer is in the
  /// Recycle Bin, where it cannot run.
  /// Restore puts it back, it installs,
  /// and 005 begins.
  @MainActor
  func recover(_ app: App) {
    app.button("fly").tap()
    app.button("launch-trash").tap()
    let pad = app.button("pad")
    XCTAssertTrue(pad.appears())
    XCTAssertEqual(pad.label, "NOTEPAD.EXE")
    pad.doubleTap()
    let stop = app.text(
      "It is in the Recycle Bin."
    )
    XCTAssertTrue(stop.appears())
    app.button("OK").tap()
    app.button("Restore").tap()
    let empty = app.text(
      "The Recycle Bin is empty."
    )
    XCTAssertTrue(empty.appears())
    app.button("close").tap()
    app.button("fly").tap()
    app.button("launch-root").tap()
    app.button("programs").tap()
    XCTAssertTrue(pad.appears())
    pad.doubleTap()
    app.button("Install").tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
  }

  /// 005: Notepad saves what is typed in
  /// the README, and shows it again.
  @MainActor
  func write(_ app: App) {
    let note = app.button("finale")
    XCTAssertTrue(note.appears())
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
    app.button("fly").tap()
    app.button("launch-finale").tap()
    XCTAssertTrue(field.appears())
    let words = field.value as? String
    XCTAssertEqual(
      words?.contains("zz"), true
    )
  }
}
