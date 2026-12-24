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
  /// Notepad's installer, back out of
  /// the Recycle Bin.
  static let restored =
    "desktop.restored.v1"
  static let notepad = "desktop.notepad.v1"
  /// What Notepad saved in the README.
  static let readme = "desktop.readme.v1"

  let store: UserDefaults?

  /// The disk as `store` last saw it.
  static func load(_ store: UserDefaults)
    -> Volume {
    var level = 1
    if store.bool(forKey: notepad) {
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
    disk.readme = store.string(
      forKey: readme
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
      Self.notepad, Self.readme,
    ]
    for key in keys {
      store?.removeObject(forKey: key)
    }
  }

  func keep(_ value: Any, _ key: String) {
    store?.set(value, forKey: key)
  }
}
