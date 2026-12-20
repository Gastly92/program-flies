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
  private static let states = [
    Self(level: 2),
    Self(level: 1),
    Self(level: 2, folder: renamed),
    Self(level: 3, folder: renamed),
    Self(level: 2, jarred: true),
  ]

  var level: Int
  var folder: String
  /// The fly's name.
  var fly = Self.pest
  /// Whether the player has caught the
  /// fly. It then lives in C:\FLY.JAR.
  var jarred: Bool

  /// Whether a fly sits on the desktop.
  /// It turns up with 002.
  var infested: Bool {
    level > 1 && !jarred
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
    default:
      .third
    }
  }

  /// The level's name, for VoiceOver.
  var title: String {
    switch level {
    case 1:
      String(localized: "Level 001")
    case 2:
      String(localized: "Level 002")
    default:
      String(localized: "Level 003")
    }
  }

  var icons: [ScreenID] {
    switch level {
    case 1:
      [.note, .setup]
    case 2:
      [.memo, .root]
    default:
      [.closing, .root]
    }
  }

  init(
    level: Int,
    folder: String = Self.original,
    jarred: Bool = false
  ) {
    self.level = level
    self.folder = folder
    self.jarred = jarred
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
    case .menu, .denied:
      true
    case .second, .memo, .swarm, .history,
      .pest:
      level == 2
    case .jar:
      level > 1 && jarred
    case .fault:
      level == 2 && !fixed
    case .upgrade, .fitting, .fitted:
      level == 2 && fixed
    case .root, .programs, .rename, .file,
      .archive, .original, .package,
      .picture, .solution:
      level > 1
    case .third, .closing, .start, .scatter,
      .present, .shelf, .annals, .dusk,
      .copy, .replica, .relic, .outcome:
      level > 2
    }
  }

  /// Where opening `target` leads. The
  /// taskbar installer only runs from a
  /// folder with the right name.
  func route(_ target: ScreenID)
    -> ScreenID {
    guard target == .upgrade else {
      return target
    }
    if level > 2 {
      return .present
    }
    return fixed ? .upgrade : .fault
  }

  func children(of page: ScreenID)
    -> [ScreenID] {
    guard contains(page) else {
      return []
    }
    switch page {
    case .root:
      return jarred
        ? [.programs, shelf, .jar]
        : [.programs, shelf]
    case .jar:
      return [.pest]
    case .programs:
      return [.upgrade]
    case .history:
      return [.archive]
    case .shelf:
      return [.archive, .annals]
    case .archive:
      return [
        .picture, .original, .package,
        .solution,
      ]
    case .annals:
      return [
        .dusk, .copy, .replica, .outcome,
      ]
    case .replica:
      return [.relic]
    default:
      return []
    }
  }

  /// C:\History. It gains a folder, and
  /// so a new picture, with each level.
  private var shelf: ScreenID {
    level > 2 ? .shelf : .history
  }

  /// The folder a file or folder sits in.
  /// Windows opened from the desktop, and
  /// the menu, have none.
  func parent(of page: ScreenID)
    -> ScreenID? {
    switch page {
    case .programs, .history, .shelf, .jar:
      .root
    case .fault, .present:
      .programs
    case .archive, .annals:
      shelf
    case .original, .package, .picture,
      .solution:
      .archive
    case .dusk, .copy, .replica, .outcome:
      .annals
    case .relic:
      .replica
    default:
      nil
    }
  }

  func path(of page: ScreenID) -> String {
    let past = "C:\\History"
    switch page {
    case .programs:
      return "C:\\" + folder
    case .jar:
      return "C:\\" + Self.jar
    case .history, .shelf:
      return past
    case .archive:
      return past + "\\001"
    case .annals:
      return past + "\\002"
    case .replica:
      return past + "\\002\\" + Self.original
    default:
      return "C:\\"
    }
  }

  /// A file's or folder's name, which is
  /// never translated. Paths and typed
  /// answers depend on it. File Explorer's
  /// shortcut has none.
  func name(of item: ScreenID) -> String? {
    switch item {
    case .programs:
      folder
    case .pest:
      fly
    case .jar:
      Self.jar
    case .replica:
      Self.original
    case .history, .shelf:
      "History"
    case .archive:
      "001"
    case .annals:
      "002"
    case .note, .memo, .closing,
      .original, .copy:
      "README.TXT"
    case .picture, .dusk:
      "WALLPAPER.BMP"
    case .setup, .package:
      Self.setup
    case .upgrade, .relic:
      "TASKBAR.EXE"
    case .solution, .outcome:
      "SOLUTION.TXT"
    default:
      nil
    }
  }
}

extension ScreenID {
  /// A finished level's folder.
  var sealed: Bool {
    self == .archive || self == .annals
  }

  /// Documents and folders open with one
  /// tap. Programs need two.
  var taps: Int {
    switch self {
    case .setup, .root, .upgrade, .package,
      .relic:
      2
    default:
      1
    }
  }

  /// Dialogs that belong to whatever
  /// was showing before them.
  var modal: Bool {
    self == .menu || self == .rename
      || self == .denied || self == .file
  }

  /// The page an animation ends on.
  var sequel: ScreenID? {
    switch self {
    case .installing:
      .ready
    case .fitting:
      .fitted
    case .swarm:
      .second
    case .scatter:
      .third
    default:
      nil
    }
  }
}
