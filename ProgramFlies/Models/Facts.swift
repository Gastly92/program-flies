import Foundation

/// What Properties shows about a file or
/// folder, besides its name.
extension Volume {
  /// How many bytes the made-up disk
  /// holds: 64 MB, room for many levels.
  static let capacity = 67_108_864
  /// How much room the Recycle Bin's
  /// installer asks for, and the Recycle
  /// Bin then takes.
  static let need = 1_048_576

  /// Sizes of files, in bytes. A text
  /// file weighs a byte a letter.
  private static let sizes: [
    ScreenID: Int
  ] = [
    .picture: 921_654, .dusk: 921_654,
    .midnight: 921_654,
    .setup: 1_213_952, .package: 1_213_952,
    .upgrade: 368_640, .relic: 368_640,
    .husk: 368_640,
    .bin: 245_760, .crate: 245_760,
    .casing: 245_760, .shell: 368_640,
    .sweeper: 184_320, .sunrise: 921_654,
    .note: 37, .original: 37,
    .verdict: 84, .tidy: 60,
    .jotting: 60,
    .solution: 55, .outcome: 114,
    .result: 78,
    .memo: 63, .copy: 63,
    .closing: 82, .hint: 82,
    .pending: 78, .notice: 78,
    .frost: 921_654, .finding: 115,
    .peel: 368_640, .rind: 245_760,
    .pith: 184_320,
    .smudge: 67, .mess: 67, .deed: 1832,
    .leaves: 921_654, .answer: 107,
    .stub: 368_640, .chip: 245_760,
    .shard: 184_320,
    .quack: 666_666, .dud: 666_666,
    .bloom: 921_654, .scrawl: 42,
    .finale: 42, .epilogue: 133,
    .reply: 93,
    .nub: 368_640, .bit: 245_760,
    .sliver: 184_320,
    .root: 512, .game: 512,
    .pest: 6, .gnat: 6,
  ]

  /// How much room each installed program
  /// takes, in the order they arrive:
  /// File Explorer, the taskbar, the
  /// Recycle Bin, Fly Sweeper, Notepad
  /// and the robot.
  private static let footprints = [
    1_474_560, 409_600, need, 286_720,
    69_632, 819_200,
  ]
  /// The free antivirus is the biggest.
  private static let bloat = 3_000_000

  /// How much of the disk a file or
  /// folder takes, from 0 to 1.
  func share(of item: ScreenID) -> Double {
    Double(size(of: item))
      / Double(Self.capacity)
  }

  /// How many bytes of the disk are
  /// unused.
  var free: Int {
    Self.capacity - size(of: .drive)
  }

  /// How many bytes the installed
  /// programs take. They show in no
  /// folder, only in what the disk has
  /// left.
  var installed: Int {
    Self.footprints.prefix(level - 1)
      .reduce(infected ? Self.bloat : 0, +)
  }

  /// How many bytes the files on the
  /// desktop take. The Recycle Bin there
  /// is counted with the disk.
  private var surface: Int {
    weight(icons.filter { $0 != .trash })
  }

  /// A size in bytes: made up, but the
  /// same every time. A folder weighs
  /// what it holds. The disk holds C:\,
  /// the desktop, the Recycle Bin (a
  /// thrown-away file still takes its
  /// room) and the installed programs.
  /// File Explorer on the desktop is
  /// only a shortcut. The flies' file
  /// takes all the room left. What
  /// Notepad can change weighs what was
  /// last saved.
  func size(of item: ScreenID) -> Int {
    switch item {
    case .root, .game:
      return Self.sizes[item] ?? 0
    case .drive:
      return cluttered
        ? Self.capacity : rest
    case .notes:
      return written.utf8.count
    case .junk:
      return Self.capacity - rest
    default:
      let inside = children(of: item)
      return inside.isEmpty
        ? Self.sizes[item] ?? 0
        : weight(inside)
    }
  }

  /// Everything on the disk but the
  /// flies' file.
  private var rest: Int {
    let files = children(of: .root)
      .filter { $0 != .junk }
    let thrown = children(of: .trash)
    return weight(files) + weight(thrown)
      + surface + installed
  }

  private func weight(_ items: [ScreenID])
    -> Int {
    items.reduce(0) { $0 + size(of: $1) }
  }
}

extension ScreenID {
  /// A text file. Notepad opens these,
  /// once it is installed.
  var prose: Bool {
    switch self {
    case .note, .memo, .closing, .original,
      .copy, .solution, .outcome, .finale,
      .hint, .result, .tidy, .jotting,
      .verdict, .pending, .notice,
      .finding, .mess, .notes, .smudge,
      .answer, .deed, .epilogue, .scrawl,
      .reply:
      true
    default:
      false
    }
  }

  /// Where a fly was caught, as
  /// Properties tells it.
  var source: String? {
    switch self {
    case .pest:
      String(localized: "Desktop")
    case .gnat:
      String(localized: "Fly Sweeper")
    default:
      nil
    }
  }

  /// The kind of file, as Properties
  /// names it.
  var kind: String {
    switch self {
    case _ where prose:
      String(localized: "Text Document")
    case .picture, .dusk, .midnight,
      .sunrise, .frost, .leaves, .bloom:
      String(localized: "Bitmap Image")
    case .setup, .package, .upgrade,
      .relic, .pest, .gnat, .bin, .husk,
      .crate, .sweeper, .shell, .casing,
      .peel, .rind, .pith, .stub, .chip,
      .shard, .quack, .dud, .nub, .bit,
      .sliver:
      String(localized: "Application")
    case .junk:
      String(localized: "Temporary File")
    case .drive:
      String(localized: "Local Disk")
    case .root, .game:
      String(localized: "Shortcut")
    case .jar:
      String(localized: "Jar")
    default:
      String(localized: "File Folder")
    }
  }
}
