import XCTest

extension InstallTests {
  /// 002: Explorer opens from its own
  /// EXE; Taskbar is not installed yet.
  @MainActor
  func verifyExplorerInstall(_ app: App) {
    let past = app.button("history")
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
    XCTAssertFalse(past.appears(within: 1))
    exe.doubleTap()
    XCTAssertTrue(past.appears())
  }
}
