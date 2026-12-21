import Foundation

/// What the game keeps between launches.
/// Previews keep nothing.
struct Ledger {
  static let receipt = "desktop.explorer.v1"
  static let taskbar = "desktop.taskbar.v1"
  static let bin = "desktop.bin.v1"
  static let label = "desktop.programs.v1"
  static let pest = "desktop.fly.v1"
  static let jar = "desktop.jar.v1"
  static let junk = "desktop.junk.v1"

  let store: UserDefaults?

  /// The disk as `store` last saw it.
  static func load(_ store: UserDefaults)
    -> Volume {
    var level = 1
    if store.bool(forKey: bin) {
      level = 4
    } else if store.bool(forKey: taskbar) {
      level = 3
    } else if store.bool(forKey: receipt) {
      level = 2
    }
    var disk = Volume(
      level: level,
      folder: store.string(forKey: label)
        ?? Volume.original,
      cleared: store.integer(forKey: junk)
    )
    disk.keep(
      fly: store.string(forKey: pest),
      jarred: store.bool(forKey: jar)
    )
    // An older save says the fly is gone
    // only by its empty name, which a
    // rename would replace.
    store.set(disk.jarred, forKey: jar)
    return disk
  }

  func keep(_ value: Any, _ key: String) {
    store?.set(value, forKey: key)
  }
}
