import Foundation

/// What Properties shows about a file or
/// folder, besides its name.
extension Volume {
  /// How many bytes the made-up disk
  /// holds.
  static let capacity = 16_777_216
  /// How much room the Recycle Bin's
  /// installer asks for.
  static let need = 1_048_576

  /// Sizes of files, in bytes. The rest
  /// weigh 38.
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
    .verdict: 148, .tidy: 66,
    .jotting: 66,
    .solution: 148, .outcome: 148,
    .result: 148,
    .memo: 64, .copy: 64,
    .closing: 82, .hint: 82,
    .pending: 78, .notice: 78,
    .frost: 921_654, .finding: 148,
    .peel: 368_640, .rind: 245_760,
    .pith: 184_320,
    .mess: 73, .smudge: 73, .deed: 1914,
    .leaves: 921_654, .answer: 148,
    .stub: 368_640, .chip: 245_760,
    .shard: 184_320, .finale: 43,
    .quack: 666_666, .dud: 666_666,
    .bloom: 921_654, .scrawl: 43,
    .epilogue: 139, .reply: 148,
    .nub: 368_640, .bit: 245_760,
    .sliver: 184_320,
    .root: 512, .game: 512,
    .pest: 6, .gnat: 6,
    .trash: 0,
  ]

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

  /// A size in bytes: made up, but the
  /// same every time. A folder weighs
  /// what it holds, and the disk what
  /// C:\ and the Recycle Bin hold: a
  /// thrown-away file still takes its
  /// room. File Explorer on the
  /// desktop is only a shortcut. The
  /// flies' file takes all the room
  /// left. A letter in Notepad's page is
  /// two bytes, and so are two in front.
  func size(of item: ScreenID) -> Int {
    switch item {
    case .root, .game:
      return Self.sizes[item] ?? 38
    case .drive:
      let thrown = children(of: .trash)
      return weight(children(of: .root))
        + weight(thrown)
    case .notes:
      return 2 + 2 * words(in: item).count
    case .junk:
      let rest = children(of: .root)
        .filter { $0 != .junk }
      return Self.capacity - weight(rest)
    default:
      let inside = children(of: item)
      return inside.isEmpty
        ? Self.sizes[item] ?? 38
        : weight(inside)
    }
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
