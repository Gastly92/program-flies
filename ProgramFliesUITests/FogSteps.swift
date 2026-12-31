import XCTest

extension InstallTests {
  /// 009: every window says Help, and
  /// Setup will not say why it stops. The
  /// virus menu runs a terminal, and is
  /// the fly's again.
  @MainActor
  func haunt(_ app: App) {
    let tool = app.button("snooze")
    XCTAssertTrue(tool.appears(within: 15))
    let robot = app.button("robot")
    XCTAssertFalse(robot.exists)
    let title = app.text("title")
    tool.doubleTap()
    XCTAssertTrue(
      app.text("Cannot proceed.").appears()
    )
    XCTAssertEqual(title.label, "Help")
    app.button("OK").tap()
    app.button("clock").tap()
    XCTAssertTrue(app.button("OK").appears())
    XCTAssertEqual(title.label, "Help")
    app.button("OK").tap()
    let fly = app.button("fly")
    XCTAssertEqual(fly.label, "Virus")
    fly.tap()
    XCTAssertTrue(
      app.button("Programs")
        .appears(within: 20)
    )
    fly.tap()
    app.button("launch-help").tap()
    app.button("Where is everyone?").tap()
    XCTAssertTrue(
      app.button("Back").appears()
    )
    app.button("close").tap()
  }

  /// 009: the robot is in a folder next
  /// to the antivirus. Its Properties
  /// let it out on OK, and Setup runs.
  @MainActor
  func rescue(_ app: App) {
    app.button("fly").tap()
    app.button("launch-root").tap()
    let way = [
      "programs", "antivirusDir",
      "quarantine",
    ]
    for folder in way {
      let row = app.button(folder)
      XCTAssertTrue(row.appears())
      row.tap()
    }
    let robot = app.button("robotExe")
    XCTAssertTrue(robot.appears())
    robot.doubleTap()
    let facts = app.button("Properties")
    XCTAssertTrue(facts.appears())
    facts.tap()
    let box = app.button("Likes flies")
    XCTAssertTrue(box.appears())
    box.tap()
    XCTAssertTrue(
      app.text("quip").appears()
    )
    XCTAssertEqual(
      box.value as? String, "Not ticked"
    )
    let jail = app.button("Quarantined")
    jail.tap()
    XCTAssertEqual(
      jail.value as? String, "Not ticked"
    )
    app.button("OK").tap()
    let balloon = app.button("balloon")
    XCTAssertTrue(balloon.appears())
    XCTAssertEqual(
      app.text("title").label,
      "File Explorer"
    )
    balloon.tap()
    app.button("OK").tap()
    app.button("close").tap()
    app.button("snooze").doubleTap()
    let install = app.button("Install")
    XCTAssertTrue(install.appears())
    install.tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
  }

  /// 010: the screen saver starts when
  /// opened, and a tap ends it.
  @MainActor
  func doze(_ app: App) {
    app.button("fly").tap()
    app.button("launch-saver").tap()
    let saver = app.button("saver")
    XCTAssertTrue(saver.appears())
    saver.tap()
    XCTAssertTrue(
      saver.waitForNonExistence(timeout: 5)
    )
    XCTAssertTrue(
      app.button("epilogue").exists
    )
  }
}
