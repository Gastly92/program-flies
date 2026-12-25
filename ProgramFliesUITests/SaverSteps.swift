import XCTest

extension InstallTests {
  /// 006: the flies' file still fills the
  /// disk from the Recycle Bin. Emptying
  /// it lets the screen saver install.
  @MainActor
  func empty(_ app: App) {
    app.button("junk").tap()
    app.button("Delete").tap()
    let folder = app.button("programs")
    XCTAssertTrue(folder.appears())
    folder.tap()
    let tool = app.button("saver")
    tool.doubleTap()
    let full = app.text(
      "Not enough disk space."
    )
    XCTAssertTrue(full.appears())
    app.button("OK").tap()
    app.button("close").tap()
    app.button("trash").tap()
    let empty = app.button("Empty")
    XCTAssertTrue(empty.appears())
    empty.tap()
    let ask = app.text(
      "Empty the Recycle Bin?"
    )
    XCTAssertTrue(ask.appears())
    empty.tap()
    let done = app.text(
      "The Recycle Bin is empty."
    )
    XCTAssertTrue(done.appears())
    app.button("close").tap()
    app.button("fly").tap()
    app.button("launch-root").tap()
    folder.tap()
    tool.doubleTap()
    app.button("Install").tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
  }

  /// 007: the screen saver runs until a
  /// tap ends it.
  @MainActor
  func rest(_ app: App) {
    let note = app.button("finale")
    XCTAssertTrue(note.appears())
    app.button("fly").tap()
    app.button("launch-screen").tap()
    let saver = app.button("screen")
    XCTAssertTrue(saver.appears())
    saver.tap()
    XCTAssertTrue(note.appears())
  }
}
