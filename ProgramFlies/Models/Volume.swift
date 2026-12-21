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
  /// looks for, in any letter case.
  static let renamed = "Program Files"
  /// The first installer's file name.
  static let setup = "SETUP.EXE"
  /// The folder the taskbar installer
  /// reports missing.
  static let missing = "C:\\" + renamed
  /// The fly's name until the player
  /// gives it another.
  static let pest = "FLY.EXE"
  /// Where caught flies live.
  static let jar = "FLY.JAR"
  /// The file the flies leave in C:\.
  static let junk = "~SWARM.TMP"
  /// What the flies wrote in it.
  static let buzz = "zzZzzzZZzzzzZzz"
  /// The Recycle Bin's installer.
  static let bin = "RECYCLE.EXE"
  private static let states = [
    Self(level: 2),
    Self(level: 1),
    Self(level: 2, folder: renamed),
    Self(level: 3, folder: renamed),
    Self(level: 2, jarred: true),
    Self(
      level: 3, folder: renamed, cleared: 3
    ),
    Self(level: 4, folder: renamed),
  ]

  var level: Int
  var folder: String
  /// The fly's name.
  var fly = Self.pest
  /// Whether the player has caught the
  /// fly. It then lives in C:\FLY.JAR.
  var jarred: Bool
  /// The level whose temporary file the
  /// player has deleted, if any.
  var cleared: Int

  /// Whether a fly sits on the desktop.
  /// It turns up with 002.
  var infested: Bool {
    level > 1 && !jarred
  }

  /// Whether the flies' temporary file
  /// sits in C:\. They leave one on 002
  /// and again on 003.
  var cluttered: Bool {
    (level == 2 || level == 3)
      && cleared != level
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
    default:
      .fourth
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
    default:
      String(localized: "Level 004")
    }
  }

  var icons: [ScreenID] {
    switch level {
    case 1:
      [.note, .setup]
    case 2:
      [.memo, .root]
    case 3:
      [.closing, .root]
    default:
      [.finale, .root, .trash]
    }
  }

  init(
    level: Int,
    folder: String = Self.original,
    jarred: Bool = false,
    cleared: Int = 0
  ) {
    self.level = level
    self.folder = folder
    self.jarred = jarred
    self.cleared = cleared
  }

  /// The earliest state of the game that
  /// can show `page`, for previews.
  init(showing page: ScreenID) {
    let match = Self.states.first {
      $0.contains(page)
    }
    self = match ?? Self(level: 1)
  }

  /// Puts back a saved fly. Builds
  /// before the jar saved an empty name
  /// for a fly that was gone: it is in
  /// the jar, under its first name.
  mutating func keep(
    fly name: String?, jarred held: Bool
  ) {
    let saved = name ?? Self.pest
    fly = saved.isEmpty ? Self.pest : saved
    jarred = held || saved.isEmpty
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

  func contains(_ page: ScreenID) -> Bool {
    switch page {
    case .desktop, .note, .setup,
      .installing, .ready:
      level == 1
    case .menu, .denied, .rename:
      true
    case .second, .memo, .swarm, .history,
      .pest:
      level == 2
    case .jar:
      level > 1 && jarred
    case .junk, .confirm:
      cluttered
    case .fault:
      level == 2 && !fixed
    case .upgrade, .fitting, .fitted:
      level == 2 && fixed
    case .root, .programs, .facts,
      .archive, .original, .package,
      .picture, .solution:
      level > 1
    case .third, .closing, .start, .scatter,
      .shelf:
      level == 3
    case .full, .drive:
      level == 3 && cluttered
    case .bin, .binning, .binned:
      level == 3 && !cluttered
    case .present, .annals, .dusk, .copy,
      .replica, .relic, .outcome:
      level > 2
    case .sweep, .fourth, .finale, .trash,
      .settled, .stacks, .vault, .hint,
      .midnight, .mirror, .husk, .crate,
      .result:
      level > 3
    }
  }

  /// Where opening `target` leads. The
  /// taskbar installer only runs from a
  /// folder with the right name, and the
  /// Recycle Bin's only with room on the
  /// disk. Neither installs twice.
  func route(_ target: ScreenID)
    -> ScreenID {
    switch target {
    case .upgrade where level > 2:
      .present
    case .upgrade:
      fixed ? .upgrade : .fault
    case .bin where level > 3:
      .settled
    case .bin:
      cluttered ? .full : .bin
    default:
      target
    }
  }
}

extension ScreenID {
  /// A finished level's folder.
  var sealed: Bool {
    self == .archive || self == .annals
      || self == .vault
  }

  /// Documents and folders open with one
  /// tap. Programs need two.
  var taps: Int {
    switch self {
    case .setup, .root, .upgrade, .package,
      .relic, .bin, .husk, .crate:
      2
    default:
      1
    }
  }

  /// Dialogs that belong to whatever
  /// was showing before them.
  var modal: Bool {
    self == .menu || self == .rename
      || self == .denied || self == .confirm
  }

  /// An installer's last page.
  var installed: Bool {
    self == .ready || self == .fitted
      || self == .binned
  }

  /// The page an animation ends on.
  var sequel: ScreenID? {
    switch self {
    case .installing:
      .ready
    case .fitting:
      .fitted
    case .binning:
      .binned
    case .sweep:
      .fourth
    case .swarm:
      .second
    case .scatter:
      .third
    default:
      nil
    }
  }
}
