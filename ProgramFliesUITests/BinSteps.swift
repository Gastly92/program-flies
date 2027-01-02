import XCTest

extension InstallTests {
  /// 003: the disk is full until the
  /// flies' file goes. Then the Recycle
  /// Bin installs from the desktop, and
  /// 004 begins.
  @MainActor
  func clear(_ app: App) {
    app.button("close").tap()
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
    app.button("temp").tap()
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
    XCTAssertTrue(
      junk.waitForNonExistence(timeout: 5)
    )
    XCTAssertEqual(
      app.button("path").label, "C:\\TEMP"
    )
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

  /// Drags sideways over the levels, from
  /// one place to another in widths of
  /// `level`, which turns the page.
  @MainActor
  private func leaf(
    _ level: XCUIElement,
    from start: CGFloat,
    to end: CGFloat
  ) {
    let spots = [start, end].map {
      level.coordinate(
        withNormalizedOffset: CGVector(
          dx: $0, dy: 0.5
        )
      )
    }
    spots[0].press(
      forDuration: 0.05,
      thenDragTo: spots[1]
    )
  }

  /// The level's badge lists the levels
  /// reached: a visit to 001, which its
  /// mark plays again, then on to 010,
  /// which asks to stop that first, and
  /// Start Over, which asks twice.
  @MainActor
  func restart(_ app: App) {
    revisit(app)
    let badge = app.button("level")
    badge.tap()
    app.button("Start Over").tap()
    let ask = app.text(
      "Start over from Level 001?"
    )
    XCTAssertTrue(ask.appears())
    app.button("Start Over").tap()
    let erase = app.button(
      "Erase Everything"
    )
    XCTAssertTrue(erase.appears())
    erase.tap()
    XCTAssertTrue(
      app.button("setup").appears()
    )
    badge.tap()
    XCTAssertFalse(
      app.button("level1")
        .appears(within: 1)
    )
  }

  @MainActor
  private func revisit(_ app: App) {
    let badge = app.button("level")
    badge.tap()
    // 010 is on the second page.
    app.button("previous").tap()
    let first = app.button("level1")
    XCTAssertTrue(first.appears())
    XCTAssertEqual(
      first.value as? String, "Solved"
    )
    first.tap()
    let tag = app.button("tag")
    let setup = app.button("setup")
    XCTAssertTrue(tag.appears())
    XCTAssertTrue(app.button("note").exists)
    XCTAssertFalse(setup.exists)
    tag.tap()
    app.button("Play Again").tap()
    XCTAssertTrue(setup.appears())
    badge.tap()
    app.button("next").tap()
    let last = app.button("level10")
    XCTAssertTrue(last.appears())
    // Off the page that slid away.
    XCTAssertTrue(
      first.waitForNonExistence(timeout: 5)
    )
    leaf(last, from: 0.2, to: 1.9)
    XCTAssertTrue(first.appears())
    leaf(first, from: 1.9, to: 0.2)
    XCTAssertTrue(last.appears())
    last.tap()
    let stop = app.button("Stop Replay")
    XCTAssertTrue(stop.appears())
    stop.tap()
    XCTAssertTrue(
      app.button("epilogue").appears()
    )
    XCTAssertFalse(tag.exists)
  }
}
