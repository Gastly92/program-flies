import XCTest

extension InstallTests {
  /// 003: the disk is full until the
  /// flies' file goes. Then the Recycle
  /// Bin installs from the desktop, and
  /// 004 begins.
  @MainActor
  func clear(_ app: App) {
    app.button("close").tap()
    let folder = app.button("programs")
    let tool = app.button("bin")
    XCTAssertEqual(tool.label, "RECYCLE.EXE")
    tool.doubleTap()
    let full = app.text(
      "Not enough disk space."
    )
    XCTAssertTrue(full.appears())
    app.button("OK").tap()
    app.button("fly").tap()
    app.button("launch-root").tap()
    app.button("properties").tap()
    let kind = app.text("Type: Local Disk")
    XCTAssertTrue(kind.appears())
    app.button("Cancel").tap()
    let junk = app.button("junk")
    junk.tap()
    let delete = app.button("Delete")
    delete.tap()
    let ask = app.text("Delete ~SWARM.TMP?")
    XCTAssertTrue(ask.appears())
    app.button("Cancel").tap()
    XCTAssertTrue(
      ask.waitForNonExistence(timeout: 5)
    )
    delete.tap()
    XCTAssertTrue(ask.appears())
    delete.tap()
    XCTAssertTrue(folder.appears())
    XCTAssertFalse(junk.exists)
    app.button("close").tap()
    tool.doubleTap()
    app.button("Install").tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    app.button("close").tap()
    let trash = app.button("trash")
    XCTAssertTrue(trash.appears())
    XCTAssertEqual(
      trash.label, "Recycle Bin"
    )
  }

  /// The level's badge starts over.
  @MainActor
  func restart(_ app: App) {
    app.button("level").tap()
    app.button("Start Over").tap()
    XCTAssertTrue(
      app.button("setup").appears()
    )
  }
}
