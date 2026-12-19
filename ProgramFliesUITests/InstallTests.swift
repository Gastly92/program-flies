import XCTest

final class InstallTests: XCTestCase {
  @MainActor
  func testFirstInstall() {
    continueAfterFailure = false
    let app = App.start()
    let note = app.button("note")
    XCTAssertTrue(note.appears())
    note.tap()
    let hint = app.text(
      "Some things are worth clicking twice."
    )
    XCTAssertTrue(hint.appears())
    app.button("close").tap()
    let setup = app.button("setup")
    setup.tap()
    let install = app.button("Install")
    XCTAssertFalse(
      install.appears(within: 1)
    )
    setup.doubleTap()
    XCTAssertTrue(install.appears())
    app.button("Cancel").tap()
    setup.doubleTap()
    install.tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
    let folder = app.button("explorer")
    XCTAssertTrue(folder.appears())
    folder.tap()
    app.button("live").tap()
    app.button("root").tap()
    app.button("history").tap()
    app.button("archive").tap()
    app.button("original").tap()
    XCTAssertTrue(hint.appears())
    let back = app.button("Back to 001")
    back.tap()
    app.button("package").tap()
    XCTAssertFalse(install.exists)
    back.tap()
    app.button("picture").tap()
    back.tap()
    app.button("solution").tap()
    back.tap()
    app.button("Up").tap()
    app.button("Up").tap()
    app.button("close").tap()
    XCTAssertTrue(folder.appears())
  }
}
