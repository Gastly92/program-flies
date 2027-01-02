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
  /// What 0.10.0 saved in a README, when
  /// one could change. Never read now,
  /// only forgotten on Start Over.
  static let words = "desktop.words.v1"
  /// Notepad's own page, C:\NOTES.TXT.
  static let notes = "desktop.notes.v1"
  /// The robot on 006: given its key, and
  /// installed.
  static let unlocked =
    "desktop.unlocked.v1"
  static let robot = "desktop.robot.v1"
  /// The free antivirus on 007:
  /// installed, and its windows closed.
  static let infected =
    "desktop.infected.v1"
  static let cured = "desktop.cured.v1"
  /// The first win in Fly Sweeper, and
  /// the name of the fly it caught.
  static let champion =
    "desktop.champion.v1"
  static let gnat = "desktop.gnat.v1"
  /// 008: the clock, set by the wizard
  /// who lives in it, and Paint,
  /// installed.
  static let clock = "desktop.clock.v1"
  static let paint = "desktop.paint.v1"
  /// 009: the menu, taken back by the
  /// flies, the robot, let out, and the
  /// screen saver, installed.
  static let menu = "desktop.menu.v1"
  static let rescued =
    "desktop.rescued.v1"
  static let saver = "desktop.saver.v1"
  /// The earlier level being played
  /// again, if one is.
  static let spot = "desktop.level.v1"
  /// The solved level whose desktop
  /// shows, if one does.
  static let desk = "desktop.desk.v1"

  let store: UserDefaults?

  /// The disk as `store` last saw it.
  static func load(_ store: UserDefaults)
    -> Volume {
    var level = 1
    if store.bool(forKey: saver) {
      level = 10
    } else if store.bool(forKey: paint) {
      level = 9
    } else if store.bool(forKey: cured) {
      level = 8
    } else if store.bool(forKey: robot) {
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
      unlocked: store.bool(
        forKey: unlocked
      ),
      infected: store.bool(
        forKey: infected
      ),
      timed: store.bool(forKey: clock),
      helped: store.bool(forKey: menu),
      rescued: store.bool(forKey: rescued)
    )
    disk.notes = store.string(
      forKey: notes
    )
    disk.fly = store.string(forKey: pest)
      ?? Volume.pest
    disk.champion = store.bool(
      forKey: champion
    )
    disk.second = store.string(forKey: gnat)
      ?? Volume.gnat
    return disk
  }

  /// Forgets everything, to start over.
  func wipe() {
    let keys = [
      Self.receipt, Self.taskbar, Self.bin,
      Self.label, Self.pest, Self.jar,
      Self.junk, Self.restored,
      Self.sweeper, Self.update,
      Self.words, Self.notes,
      Self.unlocked, Self.robot,
      Self.champion, Self.gnat,
      Self.infected, Self.cured,
      Self.clock, Self.paint, Self.menu,
      Self.rescued, Self.saver, Self.spot,
      Self.desk,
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
