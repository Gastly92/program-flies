import Foundation

@MainActor
struct AppLaunch {
  let isUITesting: Bool
  let station: Station

  init(
    arguments: [String],
    defaults: UserDefaults
  ) {
    let testing = arguments.contains(
      "-uiTesting"
    )
    isUITesting = testing
    if testing {
      let page = arguments
        .drop { $0 != "-showScreen" }
        .dropFirst()
        .first
        .flatMap(ScreenID.init(rawValue:))
      station = Station(
        preview: page ?? .desktop,
        frozen: page != nil
      )
    } else {
      station = Station(store: defaults)
    }
  }
}
