import ScreenTests
import XCTest

/// The app under test.
typealias App = XCUIApplication

extension XCUIApplication {
  /// US English and UTC, whatever the
  /// simulator is set to, so dates and
  /// numbers read the same on every runner
  /// (the scheme sets the same for unit and
  /// snapshot tests in `project.yml`).
  static let fixedRegion = [
    "-AppleLanguages", "(en)",
    "-AppleLocale", "en_US",
  ]

  @MainActor
  static func start(
    arguments: [String] = []
  ) -> XCUIApplication {
    let app = XCUIApplication()
    app.launchArguments = ["-uiTesting"]
      + fixedRegion + arguments
    app.launchEnvironment["TZ"] = "UTC"
    // This launch replaces the app `show`
    // jumps within.
    ScreenJumping.forget()
    app.launch()
    return app
  }

  /// Launches straight into one screen
  /// (`-showScreen <id>`; see the app's
  /// `ScreenID` and `ScreenHost`).
  @MainActor
  static func start(
    screen: ScreenID,
    arguments: [String] = []
  ) -> XCUIApplication {
    let show = [
      "-showScreen", screen.rawValue,
    ]
    return start(arguments: show + arguments)
  }

  /// Shows `screen` as a launch on it
  /// would: by a jump in the app an earlier
  /// `show` launched, or with a new launch
  /// (see `ScreenJumping`).
  @MainActor
  static func show(
    _ screen: ScreenID
  ) -> XCUIApplication {
    ScreenJumping.show(screen.rawValue) {
      start(
        screen: screen,
        arguments: ScreenJumping.arguments
      )
    }
  }

  /// Shows `screen` by a jump within this
  /// app, or fails: for tests of the jump
  /// itself, as `show` launches the app
  /// again when a jump fails.
  @MainActor
  func jump(
    to screen: ScreenID,
    file: StaticString = #filePath,
    line: UInt = #line
  ) {
    ScreenJumping.jump(
      to: screen.rawValue,
      in: self,
      file: file,
      line: line
    )
  }

  /// What is not in a window behind
  /// another: the app names those
  /// `behind`.
  private var live: NSPredicate {
    NSPredicate(
      format: "identifier != %@", "behind"
    )
  }

  /// A static text, by label or identifier.
  @MainActor
  func text(_ id: String) -> XCUIElement {
    staticTexts.matching(live)[id]
  }

  /// A button, by label or identifier.
  @MainActor
  func button(_ id: String) -> XCUIElement {
    buttons.matching(live)[id]
  }
}

extension XCUIElement {
  /// Waits up to `seconds` for the element
  /// to exist.
  @MainActor
  func appears(
    within seconds: TimeInterval = 5
  ) -> Bool {
    waitForExistence(timeout: seconds)
  }
}
