import Foundation

/// The fictional disk: which level the
/// player is on and what the one folder
/// they can rename is called, and the
/// fly Setup left behind. Versioned saves
/// in `Station` decide all three.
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
  static let moth = "FLY_003.EXE"
  /// Where caught flies live.
  static let jar = "FLY.JAR"
  /// The folder for temporary files.
  static let temp = "TEMP"
  /// The file the flies leave in it.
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
    "FL1ES-H1D7H-3K3Y1-N7H3L-1C3NS"
  /// The antivirus the flies found.
  static let quack = "FREE ANTIVIRUS.EXE"
  /// The windows it opens, back to front.
  /// The flies carry the last three off.
  static let popups: [ScreenID] = [
    .stuck, .fine, .maze, .doubt, .plea,
    .nag, .loot, .swag, .haul,
  ]
  /// Paint's installer.
  static let paint = "PAINT.EXE"
  /// The screen saver's installer.
  static let saver = "SCREEN SAVER.EXE"
  /// Solitaire's installer: the flies'
  /// present.
  static let cards = "SOLITAIRE.EXE"
  /// Where the antivirus puts what it
  /// does not trust.
  static let jail = "QUARANTINE"
  /// What a clock shows that nobody set.
  static let blank = "--:--"
  /// A name the programs folder never
  /// had: a wrong answer in Magic 101.
  static let decoy = "Program Fleas"
  /// The games in the menu's group.
  static let games: [ScreenID] = [
    .game, .cards,
  ]
  /// Notepad's own page.
  static let notes = "NOTES.TXT"
  /// How many characters Notepad saves.
  static let page = 500
  var level: Int
  /// The solved level whose desktop
  /// shows instead of the level's own:
  /// today's computer on an old desktop.
  var away: Int?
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
  /// The name of the one from Solitaire.
  var third = Self.moth
  /// Whether the player has ever won
  /// Solitaire. A fly from the deck then
  /// lives in C:\FLY.JAR too.
  var ace = false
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
  /// Whether the wizard in the clock has
  /// set it. Until then it shows no time.
  var timed: Bool
  /// Whether the flies have taken the
  /// taskbar's menu back, on 009.
  var helped: Bool
  /// Whether the robot is out of
  /// quarantine.
  var rescued: Bool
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
  /// sits in C:\TEMP and fills the disk.
  /// They leave it on 003.
  var cluttered: Bool {
    level == 3 && !cleared
  }

  /// Whether the robot sits by the clock.
  /// The update on 005 brings it, and on
  /// 009 it is missing at first.
  var staffed: Bool {
    level > 5 && !captive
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

  /// The level whose desktop shows.
  var spot: Int {
    away ?? level
  }

  var home: ScreenID {
    switch spot {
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
    case 8:
      .eighth
    case 9:
      .ninth
    case 10:
      .tenth
    default:
      .eleventh
    }
  }

  /// The level's name, for VoiceOver.
  var title: String {
    switch spot {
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
    case 8:
      String(localized: "Level 008")
    case 9:
      String(localized: "Level 009")
    case 10:
      String(localized: "Level 010")
    default:
      String(localized: "Level 011")
    }
  }

  /// The desktop holds only what its
  /// level needs. From 003 on, programs
  /// are in the taskbar's menu. The flies
  /// leave each installer here, but on
  /// 004 throw it away: Restore puts it
  /// back in C:\TEMP. A solved level
  /// keeps only its README. On 010 the
  /// flies leave a present on 001.
  var icons: [ScreenID] {
    guard away != nil else {
      return props
    }
    return props.filter(\.prose)
      + (gifted ? [.gift] : [])
  }

  /// Whether the flies' present waits on
  /// 001's desktop: while 010 is the
  /// level in play, for a visitor.
  var gifted: Bool {
    level == 10 && away == 1
  }

  /// What a level's own desktop holds.
  private var props: [ScreenID] {
    switch spot {
    case 1:
      [.note, .setup]
    case 2:
      [.memo, .root, .upgrade]
    case 3:
      [.closing, .bin]
    case 4:
      [.tidy, .trash]
    case 5:
      [.pending]
    case 6:
      [.mess]
    case 7:
      infected
        ? [.finale] : [.finale, .quack]
    case 8:
      [.tardy, .easel]
    case 9:
      [.hush, .snooze]
    case 10:
      [.epilogue]
    default:
      [.coda]
    }
  }

  /// What the taskbar's menu lists: Help
  /// and the installed programs, sorted by
  /// name. Notepad opens its own page.
  /// From 011 the games are in a group of
  /// their own.
  var programs: [ScreenID] {
    let all: [(ScreenID, Bool)] = [
      (.root, true),
      (.game, level > 4 && level < 11),
      (.games, level > 10),
      (.help, guided),
      (.notes, level > 5),
      (.paint, level > 8),
      (.trash, level > 3),
      (.saver, level > 9),
    ]
    return all.filter(\.1).map(\.0)
  }

  init(
    level: Int,
    folder: String = Self.original,
    jarred: Bool = false,
    cleared: Bool = false,
    restored: Bool = false,
    unlocked: Bool = false,
    infected: Bool = false,
    timed: Bool = false,
    helped: Bool = false,
    rescued: Bool = false
  ) {
    self.level = level
    self.folder = folder
    self.jarred = jarred
    self.cleared = cleared
    self.restored = restored
    self.unlocked = unlocked
    self.infected = infected
    self.timed = timed
    self.helped = helped
    self.rescued = rescued
  }

  /// The disk as an earlier level first
  /// had it, to play again: its puzzle
  /// unsolved, the ones before it solved.
  /// The flies and Notepad's page are the
  /// same on every level.
  func past(_ level: Int) -> Self {
    var disk = Self(
      level: level,
      folder: level > 2
        ? folder : Self.original,
      jarred: jarred,
      infected: level > 7,
      timed: level > 8
    )
    disk.adopt(self)
    return disk
  }

  /// Takes what every level shares from
  /// `other`: the flies and their names,
  /// and Notepad's page.
  mutating func adopt(_ other: Self) {
    fly = other.fly
    second = other.second
    third = other.third
    champion = other.champion
    ace = other.ace
    jarred = other.jarred
    notes = other.notes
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
