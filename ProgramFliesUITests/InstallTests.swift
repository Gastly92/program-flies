import XCTest

/// One playthrough, 001 to the end of
/// this build, in a single launch.
final class InstallTests: XCTestCase {
  @MainActor
  func testPlaythrough() {
    continueAfterFailure = false
    let app = App.start()
    install(app)
    swat(app)
    explore(app)
    hold(app)
    rename(app)
    arrive(app)
    clear(app)
    recover(app)
    sweep(app)
    update(app)
    write(app)
    scribble(app)
    unlock(app)
    chat(app)
    infect(app)
    shut(app)
    linger(app)
    restart(app)
  }

  /// 001: read the note, find the double
  /// tap, cancel once, then install.
  @MainActor
  private func install(_ app: App) {
    let note = app.button("note")
    XCTAssertTrue(note.appears())
    note.tap()
    let hint = app.text(
      "Some things are worth clicking twice."
    )
    XCTAssertTrue(hint.appears())
    slide(app, by: 160)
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
  }

  /// A window follows its title bar.
  @MainActor
  private func slide(
    _ app: App, by drop: CGFloat
  ) {
    let bar = app.text("title")
    let top = bar.frame.minY
    let middle = CGVector(dx: 0.5, dy: 0.5)
    let grip = bar.coordinate(
      withNormalizedOffset: middle
    )
    let down = CGVector(dx: 0, dy: drop)
    grip.press(
      forDuration: 0.2,
      thenDragTo: grip.withOffset(down)
    )
    XCTAssertGreaterThan(
      bar.frame.minY, top + 100
    )
  }

  /// 002: the fly hops when tapped and
  /// goes into the jar when captured.
  @MainActor
  private func swat(_ app: App) {
    let pest = app.button("pest")
    XCTAssertTrue(pest.appears())
    XCTAssertEqual(pest.label, "FLY_001.EXE")
    let perch = pest.frame
    pest.tap()
    XCTAssertNotEqual(pest.frame, perch)
    pest.press(forDuration: 1.5)
    app.button("Capture").tap()
    XCTAssertTrue(
      pest.waitForNonExistence(timeout: 5)
    )
  }

  /// 002: the new note, the fly in its
  /// jar, and History.
  @MainActor
  private func explore(_ app: App) {
    let memo = app.button("memo")
    XCTAssertTrue(memo.appears())
    memo.tap()
    let hint = app.text("""
      Setup left a fly behind. Flies \
      get into everything. Even names.
      """)
    XCTAssertTrue(hint.appears())
    app.button("close").tap()
    let explorer = app.button("root")
    let past = app.button("history")
    explorer.tap()
    XCTAssertFalse(past.appears(within: 1))
    explorer.doubleTap()
    app.button("programs").tap()
    let installed = app.button("explorerDir")
    XCTAssertTrue(installed.appears())
    XCTAssertEqual(
      installed.label, "File Explorer"
    )
    XCTAssertFalse(
      app.button("taskbarDir").exists
    )
    installed.tap()
    let exe = app.button("explorerExe")
    XCTAssertTrue(exe.appears())
    XCTAssertEqual(exe.label, "EXPLORER.EXE")
    exe.tap()
    XCTAssertFalse(past.exists)
    exe.doubleTap()
    XCTAssertTrue(past.appears())
    app.button("jar").tap()
    let pest = app.button("pest")
    XCTAssertTrue(pest.appears())
    pest.tap()
    let field = app.textFields["name"]
    XCTAssertTrue(field.appears())
    app.button("Cancel").tap()
    app.button("Up").tap()
    past.tap()
    app.button("archive").tap()
    let back = app.button("Back")
    for file in ["original", "picture"] {
      app.button(file).tap()
      back.tap()
    }
    app.button("package").doubleTap()
    let install = app.button("Install")
    XCTAssertTrue(back.appears())
    XCTAssertFalse(install.exists)
    back.tap()
    app.button("solution").tap()
    back.tap()
    app.button("close").tap()
  }

  /// 002: a hold on the desktop opens a
  /// menu, which refuses to delete.
  @MainActor
  private func hold(_ app: App) {
    let memo = app.button("memo")
    let delete = app.button("Delete")
    memo.press(forDuration: 1.5)
    XCTAssertTrue(delete.appears())
    let corner = CGVector(dx: 0.9, dy: 0.9)
    app.coordinate(
      withNormalizedOffset: corner
    )
    .tap()
    XCTAssertTrue(
      delete.waitForNonExistence(timeout: 5)
    )
    memo.press(forDuration: 1.5)
    delete.tap()
    let denied = app.text("Access denied.")
    XCTAssertTrue(denied.appears())
    app.button("OK").tap()
    app.button("root").doubleTap()
  }

  /// 002: the installer fails until the
  /// folder has the name it looks for.
  @MainActor
  private func rename(_ app: App) {
    let folder = app.button("programs")
    let tool = app.button("upgrade")
    let install = app.button("Install")
    XCTAssertTrue(folder.appears())
    folder.tap()
    tool.doubleTap()
    let stop = app.text(
      "Setup cannot continue."
    )
    XCTAssertTrue(stop.appears())
    app.button("OK").tap()
    app.button("path").tap()
    let field = app.textFields["name"]
    XCTAssertTrue(field.appears())
    slide(app, by: 330)
    let end = CGVector(dx: 0.95, dy: 0.5)
    let tail = field.coordinate(
      withNormalizedOffset: end
    )
    tail.tap()
    let bar = app.text("title")
    XCTAssertTrue(
      bar.isHittable, app.debugDescription
    )
    XCTAssertTrue(field.isHittable)
    let erase = String(
      repeating: XCUIKeyboardKey.delete
        .rawValue,
      count: 13
    )
    field.typeText(erase)
    field.typeText("program files\n")
    app.button("Up").tap()
    XCTAssertTrue(folder.appears())
    XCTAssertEqual(
      folder.label.lowercased(),
      "program files"
    )
    folder.tap()
    tool.doubleTap()
    XCTAssertTrue(install.appears())
    install.tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
  }

  /// 003: the taskbar, and 002 kept in
  /// History as the player found it.
  @MainActor
  private func arrive(_ app: App) {
    let note = app.button("closing")
    XCTAssertTrue(note.appears())
    let fly = app.button("fly")
    XCTAssertTrue(app.text("clock").exists)
    let launch = app.button("launch-root")
    fly.tap()
    launch.tap()
    app.button("shelf").tap()
    app.button("annals").tap()
    let path = app.button("path")
    fly.tap()
    XCTAssertTrue(launch.appears())
    fly.tap()
    XCTAssertTrue(
      launch.waitForNonExistence(timeout: 5)
    )
    XCTAssertEqual(
      path.label, "C:\\History\\002"
    )
    let copy = app.button("replica")
    XCTAssertEqual(
      copy.label, "Program Flies"
    )
    copy.tap()
    XCTAssertEqual(
      path.label,
      "C:\\History\\002\\Program Flies"
    )
    app.button("relic").doubleTap()
    let back = app.button("Back")
    back.tap()
    app.button("Up").tap()
    app.button("outcome").tap()
    XCTAssertTrue(back.appears())
    let close = app.button("close")
    close.tap()
    XCTAssertTrue(
      back.waitForNonExistence(timeout: 5)
    )
    let tab = app.button("tab-root")
    XCTAssertTrue(tab.exists)
    close.tap()
    note.tap()
    XCTAssertFalse(back.exists)
    XCTAssertTrue(fly.exists)
  }
}
