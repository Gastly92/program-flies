import XCTest

extension InstallTests {
  /// 008: Paint's setup wants the time.
  /// The wizard in the clock sets it for
  /// whoever passes Magic 101, and a
  /// wrong answer starts it again.
  @MainActor
  func enchant(_ app: App) {
    let tool = app.button("easel")
    XCTAssertTrue(tool.appears(within: 15))
    let clock = app.button("clock")
    XCTAssertEqual(
      clock.label, "Clock, not set"
    )
    tool.doubleTap()
    let stop = app.text(
      "The date and time are not set."
    )
    XCTAssertTrue(stop.appears())
    app.button("OK").tap()
    clock.tap()
    let begin = app.button("Begin")
    XCTAssertTrue(begin.appears())
    begin.tap()
    app.button("Once").tap()
    let again = app.button("Start again")
    XCTAssertTrue(again.appears())
    again.tap()
    let answers = [
      "Twice", "Program Files", "Restore",
    ]
    for answer in answers {
      let pick = app.button(answer)
      XCTAssertTrue(pick.appears())
      pick.tap()
    }
    let done = app.text("""
      Correct! Tick, tock. Your clock is \
      set.
      """)
    XCTAssertTrue(done.appears())
    app.button("OK").tap()
    XCTAssertNotEqual(
      clock.label, "Clock, not set"
    )
    tool.doubleTap()
    let install = app.button("Install")
    XCTAssertTrue(install.appears())
    install.tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
  }

  /// 010: the robot is by the clock, and
  /// the wizard in it remembers nothing
  /// of 001.
  @MainActor
  func linger(_ app: App) {
    let note = app.button("epilogue")
    XCTAssertTrue(note.appears(within: 15))
    let balloon = app.button("balloon")
    XCTAssertEqual(
      balloon.label,
      "It is quiet again. The good kind."
    )
    balloon.tap()
    XCTAssertTrue(app.button("OK").appears())
    app.button("OK").tap()
    XCTAssertFalse(balloon.exists)
    app.button("clock").tap()
    let mage = app.text("""
      Level 001? I must have been there. \
      I do not remember what I was doing.
      """)
    XCTAssertTrue(mage.appears())
    app.button("close").tap()
  }

  /// 010: a finger paints on Paint's
  /// page, and Clear wipes it.
  @MainActor
  func daub(_ app: App) {
    app.button("fly").tap()
    app.button("launch-paint").tap()
    let page = app.descendants(
      matching: .any
    )["page"]
    XCTAssertTrue(page.appears())
    XCTAssertEqual(
      page.value as? String, "Painted: 0"
    )
    app.button("Red").tap()
    page.tap()
    XCTAssertEqual(
      page.value as? String, "Painted: 1"
    )
    app.button("Clear").tap()
    XCTAssertEqual(
      page.value as? String, "Painted: 0"
    )
    app.button("close").tap()
  }
}
