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
  /// The update that installs Notepad.
  /// Not `desktop.notepad.v1`, which
  /// 0.5.0 kept for something else.
  static let update = "desktop.update.v1"
  /// What Notepad saved in the level's
  /// README. Not `desktop.text.v1`: in
  /// 0.7.0 that was the temporary end's,
  /// and would hide the clue on 006.
  static let text = "desktop.words.v1"
  /// Notepad's own page, C:\NOTES.TXT.
  static let notes = "desktop.notes.v1"
  /// The flies' file on 006: in the
  /// Recycle Bin, and gone for good.
  static let tossed = "desktop.tossed.v1"
  static let dumped = "desktop.dumped.v1"
  static let saver = "desktop.saver.v1"

  let store: UserDefaults?

  /// The disk as `store` last saw it.
  static func load(_ store: UserDefaults)
    -> Volume {
    var level = 1
    if store.bool(forKey: saver) {
      level = 7
    } else if store.bool(forKey: update) {
      level = 6
    } else if store.bool(forKey: sweeper) {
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
      ),
      tossed: store.bool(forKey: tossed),
      dumped: store.bool(forKey: dumped)
    )
    disk.notes = store.string(
      forKey: notes
    )
    disk.readme = store.string(
      forKey: text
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
      Self.sweeper, Self.update,
      Self.text, Self.notes, Self.tossed,
      Self.dumped, Self.saver,
    ]
    keys.forEach(drop)
  }

  /// Forgets one thing.
  func drop(_ key: String) {
    store?.removeObject(forKey: key)
  }

  func keep(_ value: Any, _ key: String) {
    store?.set(value, forKey: key)
  }
}
