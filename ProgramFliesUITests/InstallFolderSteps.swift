import XCTest

extension InstallTests {
  /// 002: Explorer's own EXE says it is
  /// already running; Taskbar is not
  /// installed yet. Ends in C:\.
  @MainActor
  func verifyExplorerInstall(_ app: App) {
    let jar = app.button("jar")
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
    // Waits, so this tap cannot pair up
    // with the double tap that follows.
    let okay = app.button("OK")
    XCTAssertFalse(okay.appears(within: 1))
    exe.doubleTap()
    XCTAssertTrue(okay.appears())
    okay.tap()
    XCTAssertTrue(exe.appears())
    app.button("Up").tap()
    XCTAssertTrue(installed.appears())
    app.button("Up").tap()
    XCTAssertTrue(jar.appears())
  }
}
