import XCTest

extension InstallTests {
  /// 007: the free antivirus installs.
  /// The flies carry three of its windows
  /// off, and the robot counts.
  @MainActor
  func infect(_ app: App) {
    app.button("quack").doubleTap()
    app.button("Install").tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
    let nag = app.text("""
      3,000,000 problems found. Buy the \
      full version.
      """)
    XCTAssertTrue(nag.appears(within: 15))
    XCTAssertEqual(
      app.button("balloon").label,
      "They took three. I counted."
    )
    let more = app.button("tabs-more")
    let back = app.button("tabs-back")
    XCTAssertTrue(
      app.button("tab-stuck").exists
    )
    more.tap()
    XCTAssertTrue(back.appears())
    XCTAssertTrue(
      app.button("tab-nag").exists
    )
    back.tap()
    XCTAssertTrue(more.appears())
    app.button("tab-fine").tap()
    app.button("lift").tap()
    XCTAssertTrue(
      app.text("Terms of protection")
        .appears()
    )
  }

  /// 007: each window closes its own way:
  /// by asking twice, by its quietest
  /// button, at the end of the small
  /// print, and from the taskbar.
  @MainActor
  func shut(_ app: App) {
    let leave = app.button("leave")
    let bar = app.text("title")
    let middle = CGVector(dx: 0.5, dy: 0.5)
    for _ in 1...8 where !leave.isHittable {
      let from = bar
        .coordinate(
          withNormalizedOffset: middle
        )
        .withOffset(CGVector(dx: 0, dy: 200))
      let rise = CGVector(dx: 0, dy: -110)
      from.press(
        forDuration: 0.1,
        thenDragTo: from.withOffset(rise)
      )
    }
    leave.tap()
    let close = app.button("close")
    close.tap()
    close.tap()
    close.tap()
    let sure = app.button("Yes")
    XCTAssertTrue(sure.appears())
    app.button("No").tap()
    close.tap()
    sure.tap()
    let loud = app.button("YES!!")
    XCTAssertTrue(loud.appears())
    loud.tap()
    let price = app.text("""
      Thank you. Your free scan is now \
      $100.
      """)
    XCTAssertTrue(price.appears())
    app.button("odd").tap()
    let last = app.button("tab-stuck")
    XCTAssertFalse(close.exists)
    last.tap()
    let quit = app.button("quit")
    XCTAssertTrue(quit.appears())
    quit.tap()
  }

  /// 008: the windows are gone, the
  /// antivirus is not.
  @MainActor
  func linger(_ app: App) {
    let note = app.button("epilogue")
    XCTAssertTrue(note.appears(within: 15))
    let balloon = app.button("balloon")
    XCTAssertEqual(
      balloon.label, "It is still installed."
    )
    balloon.tap()
    XCTAssertTrue(app.button("OK").appears())
    app.button("OK").tap()
    XCTAssertFalse(balloon.exists)
  }
}
