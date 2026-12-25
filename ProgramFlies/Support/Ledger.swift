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
  /// Not `desktop.junk.v1`: 0.4.0 kept a
  /// level number there, which would
  /// read as true.
  static let junk = "desktop.swept.v1"
  /// Fly Sweeper's setup, back out of
  /// the Recycle Bin.
  static let restored =
    "desktop.restored.v1"
  static let sweeper = "desktop.sweeper.v1"
  /// How many flies Fly Sweeper caught.
  static let caught = "desktop.caught.v1"

  let store: UserDefaults?

  /// The disk as `store` last saw it.
  static func load(_ store: UserDefaults)
    -> Volume {
    var level = 1
    if store.bool(forKey: sweeper) {
      level = 5
    } else if store.bool(forKey: bin) {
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
      jarred: store.bool(forKey: jar),
      cleared: store.bool(forKey: junk),
      restored: store.bool(
        forKey: restored
      )
    )
    disk.caught = store.integer(
      forKey: caught
    )
    disk.fly = store.string(forKey: pest)
      ?? Volume.pest
    return disk
  }

  /// Forgets everything, to start over.
  func wipe() {
    let keys = [
      Self.receipt, Self.taskbar, Self.bin,
      Self.label, Self.pest, Self.jar,
      Self.junk, Self.restored,
      Self.sweeper, Self.caught,
    ]
    for key in keys {
      store?.removeObject(forKey: key)
    }
  }

  func keep(_ value: Any, _ key: String) {
    store?.set(value, forKey: key)
  }
}
