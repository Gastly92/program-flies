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
  /// Notepad's installer.
  static let pad = "NOTEPAD.EXE"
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
  ]

  var level: Int
  var folder: String
  /// The fly's name.
  var fly = Self.pest
  /// Whether the player has caught the
  /// fly. It then lives in C:\FLY.JAR.
  var jarred: Bool
  /// Whether the player has deleted the
  /// flies' temporary file.
  var cleared: Bool
  /// Whether the player has restored
  /// Notepad's installer from the
  /// Recycle Bin.
  var restored: Bool
  /// What Notepad saved in the README,
  /// once it has saved anything.
  var readme: String?

  /// Whether a fly sits on the desktop.
  /// It turns up with 002.
  var infested: Bool {
    level > 1 && !jarred
  }

  /// Whether the flies' temporary file
  /// sits in C:\. They leave it on 003.
  var cluttered: Bool {
    level == 3 && !cleared
  }

  /// Whether Notepad's installer lies
  /// in the Recycle Bin. The flies throw
  /// it away on 004.
  var binned: Bool {
    level == 4 && !restored
  }

  /// The README's text on the last
  /// desktop, as Notepad shows it.
  var words: String {
    readme ?? String(localized: """
      This is as far as the computer \
      goes for now. More levels are \
      being installed.
      """)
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
    default:
      .fifth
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
    default:
      String(localized: "Level 005")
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
    case 4:
      [.tidy, .root, .trash]
    default:
      [.finale, .root, .trash]
    }
  }

  /// What the taskbar's menu lists: the
  /// installed programs. Notepad opens
  /// the README, the one file it can
  /// change.
  var programs: [ScreenID] {
    var items: [ScreenID] = [.root]
    if level > 3 {
      items.append(.trash)
    }
    if level > 4 {
      items.append(.finale)
    }
    return items
  }

  init(
    level: Int,
    folder: String = Self.original,
    jarred: Bool = false,
    cleared: Bool = false,
    restored: Bool = false
  ) {
    self.level = level
    self.folder = folder
    self.jarred = jarred
    self.cleared = cleared
    self.restored = restored
  }

  /// The earliest state of the game that
  /// can show `page`, for previews.
  init(showing page: ScreenID) {
    let match = Self.states.first {
      $0.contains(page)
    }
    self = match ?? Self(level: 1)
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
    case .menu, .denied, .rename, .reset:
      true
    case .second, .memo, .swarm, .history,
      .pest:
      level == 2
    case .jar:
      level > 1 && jarred
    case .junk, .confirm, .full, .drive:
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
    case .bin, .binning, .binned:
      level == 3 && !cluttered
    case .present, .annals, .dusk, .copy,
      .replica, .relic, .outcome:
      level > 2
    case .trash, .settled, .vault, .hint,
      .midnight, .mirror, .husk, .crate,
      .result:
      level > 3
    case .sweep, .fourth, .tidy, .stacks:
      level == 4
    case .lost:
      binned
    case .pad, .typing, .typed, .emptied:
      level == 4 && restored
    case .flurry, .fifth, .finale, .penned,
      .tools,
      .depot, .cellar, .sunrise, .jotting,
      .twin, .shell, .casing, .verdict:
      level > 4
    }
  }

  /// Where opening `target` leads. The
  /// taskbar installer only runs from a
  /// folder with the right name, and the
  /// Recycle Bin's only with room on the
  /// disk. Notepad's cannot run from the
  /// Recycle Bin. None installs twice.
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
    case .pad where level > 4:
      .penned
    case .pad:
      binned ? .lost : .pad
    default:
      target
    }
  }
}

extension ScreenID {
  /// A finished level's folder.
  var sealed: Bool {
    self == .archive || self == .annals
      || self == .vault || self == .cellar
  }

  /// Documents and folders open with one
  /// tap. Programs need two.
  var taps: Int {
    switch self {
    case .setup, .root, .upgrade, .package,
      .relic, .bin, .husk, .crate, .pad,
      .shell, .casing:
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
      || self == .reset
  }

  /// An installer's last page.
  var installed: Bool {
    self == .ready || self == .fitted
      || self == .binned || self == .typed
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
    case .typing:
      .typed
    case .flurry:
      .fifth
    case .swarm:
      .second
    case .scatter:
      .third
    default:
      nil
    }
  }
}
