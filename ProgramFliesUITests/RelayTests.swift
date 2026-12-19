import XCTest

final class RelayTests: XCTestCase {
  @MainActor
  func testNightShift() {
    continueAfterFailure = false
    let app = App.start()
    let note = app.button("note")
    XCTAssertTrue(note.appears())
    note.tap()
    XCTAssertTrue(
      app.text("Blackwater Point").appears()
    )
    app.button("close").tap()
    app.button("tapes").tap()
    XCTAssertTrue(
      app.text("23:23").appears()
    )
    app.button("close").tap()
    app.button("Hint").tap()
    app.button("Another hint").tap()
    app.button("Reveal answer").tap()
    app.button("close").tap()
    app.button("terminal").tap()
    let field = app.textFields["command"]
    XCTAssertTrue(field.appears())
    field.tap()
    field.typeText("000\n")
    XCTAssertTrue(app.text("miss").appears())
    field.tap()
    field.typeText("log\n")
    XCTAssertTrue(app.text("768").appears())
    field.tap()
    field.typeText("768")
    app.button("sendRelay").tap()
    XCTAssertTrue(
      app.text("solved").appears()
    )
  }
}
