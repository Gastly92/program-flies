import Combine
import Foundation

@MainActor
final class Station: ObservableObject {
  // Preserve the seed and solved flag
  // independently of navigation and input.
  private static let level = "afterHours.v1"
  private static let solved =
    "afterHours.v1.solved"

  let archive: Archive
  @Published private(set) var page: ScreenID
  @Published var input = ""
  private let store: UserDefaults?

  init(store: UserDefaults) {
    self.store = store
    var seed = store.integer(
      forKey: Self.level
    )
    if seed < 1 {
      seed = Int.random(in: 1...96_000)
      store.set(seed, forKey: Self.level)
    }
    archive = Archive(seed: seed)
    page = store.bool(forKey: Self.solved)
      ? .recovered : .desktop
  }

  /// Fixed data for isolated UI tests and
  /// screenshots. Never write to a save.
  init(preview: ScreenID) {
    store = nil
    archive = Archive(seed: 42_136)
    page = preview
  }

  private func open(_ screen: ScreenID) {
    input = ""
    page = screen
  }

  func submit() {
    let result = archive.response(to: input)
    if result == .recovered {
      store?.set(true, forKey: Self.solved)
    }
    open(result)
  }
}

extension Station {
  func show(_ screen: ScreenID)
    -> () -> Void {
    { self.open(screen) }
  }
}
