import Foundation

/// The fictional disk: which level the
/// player is on and what the one folder
/// they can rename is called, and the
/// fly Setup left behind. Versioned saves
/// in `Station` decide all three. The
/// contents of History are fixed for this
/// edition of the game.
struct Volume {
  /// The folder's name as the player
  /// finds it on 002.
  static let original = "Program Flies"
  /// The name the taskbar installer
  /// looks for, in any letter case. Every
  /// installed program has a folder in
  /// it, and nothing else is there.
  static let renamed = "Program Files"
  /// The first installer's file name.
  static let setup = "SETUP.EXE"
  /// The folder the taskbar installer
  /// reports missing.
  static let missing = "C:\\" + renamed
  /// The fly's name until the player
  /// gives it another.
  static let pest = "FLY_001.EXE"
  static let gnat = "FLY_002.EXE"
  /// Where caught flies live.
  static let jar = "FLY.JAR"
  /// The file the flies leave in C:\.
  static let junk = "~SWARM.TMP"
  /// What the flies wrote in it.
  static let buzz = "zzZzzzZZzzzzZzz"
  /// The Recycle Bin's installer.
  static let bin = "RECYCLE.EXE"
  /// Fly Sweeper's installer.
  static let sweeper = "SWEEPER.EXE"
  /// The license nobody reads.
  static let deed = "LICENSE.TXT"
  /// The product key at the end of it.
  static let key =
    "FL1ES-4TE7H-3K3YL-4B3L0-FFTH3"
  /// The antivirus the flies found.
  static let quack = "FREE ANTIVIRUS.EXE"
  /// The windows it opens, back to front.
  /// The flies carry the last three off.
  static let popups: [ScreenID] = [
    .stuck, .fine, .maze, .doubt, .plea,
    .nag, .loot, .swag, .haul,
  ]
  /// Notepad's own page.
  static let notes = "NOTES.TXT"
  /// How many characters Notepad saves.
  static let page = 500
  private static let states = [
    Self(level: 2),
    Self(level: 1),
    Self(level: 2, folder: renamed),
    Self(level: 3, folder: renamed),
    Self(level: 2, jarred: true),
    Self(
      level: 3,
      folder: renamed,
      cleared: true
    ),
    Self(level: 4, folder: renamed),
    Self(
      level: 4,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 5,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 6,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 6,
      folder: renamed,
      restored: true,
      unlocked: true
    ),
    Self(
      level: 7,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 7,
      folder: renamed,
      restored: true,
      infected: true
    ),
    Self(
      level: 8,
      folder: renamed,
      restored: true,
      infected: true
    ),
  ]

  var level: Int
  var folder: String
  /// The fly's name.
  var fly = Self.pest
  /// The name of the one from Fly
  /// Sweeper.
  var second = Self.gnat
  /// Whether the player has ever won Fly
  /// Sweeper. A fly from the board then
  /// lives in C:\FLY.JAR too.
  var champion = false
  /// Whether the player has caught the
  /// fly. It then lives in C:\FLY.JAR.
  var jarred: Bool
  /// Whether the player has deleted the
  /// flies' temporary file.
  var cleared: Bool
  /// Whether the player has restored
  /// Fly Sweeper's setup from the
  /// Recycle Bin.
  var restored: Bool
  /// Whether the robot has its key.
  var unlocked: Bool
  /// Whether the free antivirus is
  /// installed. It is a virus.
  var infected: Bool
  /// Whether the flies have carried off
  /// their share of its windows. Not
  /// saved: a relaunch leaves the rest.
  var looted = false
  /// What it saved in C:\NOTES.TXT, once
  /// there is one.
  var notes: String?

  /// Whether an update waits for the
  /// computer to restart.
  var outdated: Bool {
    level == 5
  }

  /// Whether a fly sits on the desktop.
  /// It turns up with 002.
  var infested: Bool {
    level > 1 && !jarred
  }

  /// Whether the flies' temporary file
  /// sits in C:\ and fills the disk.
  /// They leave it on 003.
  var cluttered: Bool {
    level == 3 && !cleared
  }

  /// Whether the robot sits by the clock.
  /// The update on 005 brings it.
  var staffed: Bool {
    level > 5
  }

  /// Whether Fly Sweeper's setup lies
  /// in the Recycle Bin. The flies throw
  /// it away on 004.
  var binned: Bool {
    level == 4 && !restored
  }

  /// Whether the folder now has the name
  /// the taskbar installer looks for.
  var fixed: Bool {
    folder.lowercased()
      == Self.renamed.lowercased()
  }

  var home: ScreenID {
    switch level {
    case 1:
      .desktop
    case 2:
      .second
    case 3:
      .third
    case 4:
      .fourth
    case 5:
      .fifth
    case 6:
      .sixth
    case 7:
      .seventh
    default:
      .eighth
    }
  }

  /// The level's name, for VoiceOver.
  var title: String {
    switch level {
    case 1:
      String(localized: "Level 001")
    case 2:
      String(localized: "Level 002")
    case 3:
      String(localized: "Level 003")
    case 4:
      String(localized: "Level 004")
    case 5:
      String(localized: "Level 005")
    case 6:
      String(localized: "Level 006")
    case 7:
      String(localized: "Level 007")
    default:
      String(localized: "Level 008")
    }
  }

  /// The desktop holds only what its
  /// level needs. From 003 on, programs
  /// are in the taskbar's menu. The flies
  /// leave each installer here, and on
  /// 004 throw it away: it is back once
  /// restored.
  var icons: [ScreenID] {
    switch level {
    case 1:
      [.note, .setup]
    case 2:
      [.memo, .root, .upgrade]
    case 3:
      [.closing, .bin]
    case 4:
      binned
        ? [.tidy, .trash]
        : [.tidy, .trash, .sweeper]
    case 5:
      [.pending]
    case 6:
      [.mess]
    case 7:
      infected
        ? [.finale] : [.finale, .quack]
    default:
      [.epilogue]
    }
  }

  /// What the taskbar's menu lists: the
  /// installed programs. Notepad opens
  /// its own page.
  var programs: [ScreenID] {
    var items: [ScreenID] = [.root]
    if level > 3 {
      items.append(.trash)
    }
    if level > 4 {
      items.append(.game)
    }
    if level > 5 {
      items.append(.notes)
    }
    return items
  }

  init(
    level: Int,
    folder: String = Self.original,
    jarred: Bool = false,
    cleared: Bool = false,
    restored: Bool = false,
    unlocked: Bool = false,
    infected: Bool = false
  ) {
    self.level = level
    self.folder = folder
    self.jarred = jarred
    self.cleared = cleared
    self.restored = restored
    self.unlocked = unlocked
    self.infected = infected
  }

  /// The earliest state of the game that
  /// can show `page`, for previews.
  init(showing page: ScreenID) {
    let match = Self.states.first {
      $0.contains(page)
    }
    self = match ?? Self(level: 1)
    champion = page == .gnat
    jarred = jarred || champion
    notes = page == .notes ? Self.buzz : nil
    looted = page == .tally || page == .pile
  }

  /// The text Notepad opens its own page
  /// with: blank until it has saved
  /// something there.
  var written: String {
    notes ?? ""
  }

  /// Whether `code` holds the product key.
  /// Case, dashes and spaces do not
  /// matter, nor O for 0 or I for 1, nor
  /// a wrong guess it was pasted next to.
  static func opens(_ code: String)
    -> Bool {
    plain(code).contains(plain(key))
  }

  private static func plain(
    _ code: String
  ) -> String {
    code.uppercased()
      .filter { $0.isLetter || $0.isNumber }
      .replacingOccurrences(
        of: "O", with: "0"
      )
      .replacingOccurrences(
        of: "I", with: "1"
      )
  }

  /// A typed name without outer spaces,
  /// short enough to fit a window.
  static func clean(_ text: String)
    -> String {
    let name = text.trimmingCharacters(
      in: .whitespacesAndNewlines
    )
    return String(name.prefix(32))
  }
}
