import Foundation

/// What the app does at launch: read the
/// launch arguments and open the game.
/// Kept out of the `App` so it can be unit
/// tested.
@MainActor
struct AppLaunch {
  let isUITesting: Bool
  /// For UI tests (`-screenJumps`): hidden
  /// buttons that show any screen without a
  /// new launch (`ScreenHost`).
  let jumpable: Bool
  /// The screen shown first: in UI tests
  /// the one given with `-showScreen <id>`.
  let screen: ScreenID
  let station: Station

  init(
    arguments: [String],
    defaults: UserDefaults
  ) {
    let testing = arguments.contains(
      "-uiTesting"
    )
    isUITesting = testing
    jumpable = testing
      && arguments.contains("-screenJumps")
    if testing {
      let page = arguments
        .drop { $0 != "-showScreen" }
        .dropFirst()
        .first
        .flatMap(ScreenID.init(rawValue:))
      let first = page ?? .desktop
      screen = first
      station = Station(
        preview: first,
        frozen: page != nil
      )
    } else {
      screen = .desktop
      station = Station(store: defaults)
    }
  }

  /// The game as a launch on `screen`
  /// opens it, held still and with no save,
  /// so a jump (`ScreenHost`) shows the
  /// screen as a fresh launch does.
  static func reset(
    for screen: ScreenID
  ) -> Station {
    Station(preview: screen)
  }
}
