/// A single versioned install receipt
/// unlocks Explorer and the immutable 001
/// files together. The contents of 001 are
/// fixed for this edition of the game.
struct Volume {
  let installed: Bool

  var home: ScreenID {
    installed ? .second : .desktop
  }

  func contains(_ page: ScreenID) -> Bool {
    switch page {
    case .desktop, .note, .setup,
      .installing, .ready:
      !installed
    case .second, .swarm, .root, .live,
      .history, .archive, .original,
      .package, .picture, .solution:
      installed
    }
  }

  func children(of page: ScreenID)
    -> [ScreenID] {
    guard installed else {
      return []
    }
    switch page {
    case .root:
      return [.live, .history]
    case .live:
      return [.root]
    case .history:
      return [.archive]
    case .archive:
      return [
        .picture, .original, .package,
        .solution,
      ]
    default:
      return []
    }
  }
}
