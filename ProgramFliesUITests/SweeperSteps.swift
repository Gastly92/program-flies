import XCTest

extension InstallTests {
  /// 004: Fly Sweeper's setup is in the
  /// Recycle Bin, where it cannot run.
  /// Restore puts it back in C:\TEMP,
  /// it installs from there, and 005
  /// begins.
  @MainActor
  func recover(_ app: App) {
    app.button("fly").tap()
    app.button("launch-trash").tap()
    let file = app.button("sweeper")
    XCTAssertTrue(file.appears())
    XCTAssertEqual(file.label, "SWEEPER.EXE")
    file.doubleTap()
    let stop = app.text(
      "It is in the Recycle Bin."
    )
    XCTAssertTrue(stop.appears())
    app.button("OK").tap()
    XCTAssertEqual(
      app.text("path").label,
      "C:\\TEMP\\SWEEPER.EXE"
    )
    app.button("Restore").tap()
    let empty = app.text(
      "The Recycle Bin is empty."
    )
    XCTAssertTrue(empty.appears())
    app.button("close").tap()
    app.button("fly").tap()
    app.button("launch-root").tap()
    app.button("temp").tap()
    XCTAssertTrue(file.appears())
    file.doubleTap()
    app.button("Install").tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
  }

  /// 005: Fly Sweeper takes a trap and a
  /// flag, takes them back, looks, and
  /// deals again.
  @MainActor
  func sweep(_ app: App) {
    let note = app.button("pending")
    XCTAssertTrue(note.appears())
    app.button("fly").tap()
    app.button("launch-game").tap()
    let report = app.staticTexts["report"]
    XCTAssertTrue(report.appears())
    let shut = NSPredicate(
      format: "value == %@", "Closed"
    )
    let name = app.buttons
      .matching(shut).firstMatch.identifier
    let square = app.button(name)
    app.button("Trap").tap()
    square.tap()
    XCTAssertEqual(
      square.value as? String, "Trap"
    )
    square.tap()
    app.button("Flag").tap()
    square.tap()
    XCTAssertEqual(
      square.value as? String, "Flagged"
    )
    square.tap()
    app.button("Look").tap()
    square.tap()
    XCTAssertNotEqual(
      square.value as? String, "Trap"
    )
    app.button("New Game").tap()
    XCTAssertTrue(square.appears())
    app.button("close").tap()
  }
}
