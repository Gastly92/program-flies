/// The folders of the fictional disk:
/// what each holds, where each sits and
/// what everything is called.
extension Volume {
  /// Folders whose contents never change.
  private static let shelves: [
    ScreenID: [ScreenID]
  ] = [
    .history: [.archive],
    .shelf: [.archive, .annals],
    .stacks: [.archive, .annals, .vault],
    .archive: [
      .picture, .original, .solution,
    ],
    .annals: [.dusk, .copy, .outcome],
    .vault: [.midnight, .hint, .result],
    .depot: [
      .archive, .annals, .vault, .cellar,
    ],
    .cellar: [
      .sunrise, .jotting, .verdict,
    ],
    .loft: [
      .archive, .annals, .vault, .cellar,
      .larder,
    ],
    .larder: [.frost, .notice, .finding],
    .mound: [
      .archive, .annals, .vault, .cellar,
      .larder, .attic,
    ],
    .attic: [.leaves, .smudge, .answer],
    .heap: [
      .archive, .annals, .vault, .cellar,
      .larder, .attic, .garret,
    ],
    .garret: [.bloom, .scrawl, .reply],
    .trove: [
      .archive, .annals, .vault, .cellar,
      .larder, .attic, .garret, .nook,
    ],
    .nook: [.drizzle, .missive, .upshot],
  ]

  private static let parents: [
    ScreenID: ScreenID
  ] = [
    .programs: .root, .history: .root,
    .shelf: .root, .stacks: .root,
    .depot: .root, .loft: .root,
    .mound: .root, .heap: .root,
    .trove: .root,
    .drizzle: .nook, .missive: .nook,
    .upshot: .nook,
    .bloom: .garret, .scrawl: .garret,
    .reply: .garret,
    .jar: .root, .junk: .root,
    .lost: .trash, .deed: .root,
    .original: .archive,
    .picture: .archive, .solution: .archive,
    .dusk: .annals, .copy: .annals,
    .outcome: .annals,
    .midnight: .vault, .hint: .vault,
    .result: .vault,
    .sunrise: .cellar, .jotting: .cellar,
    .verdict: .cellar,
    .frost: .larder, .notice: .larder,
    .finding: .larder,
    .leaves: .attic, .smudge: .attic,
    .answer: .attic,
  ]

  private static let names: [
    ScreenID: String
  ] = [
    .jar: jar, .junk: junk,
    .notes: notes,
    .heap: "History", .trove: "History",
    .nook: "008", .easel: paint,
    .drizzle: "WALLPAPER.BMP",
    .missive: "README.TXT",
    .tardy: "README.TXT",
    .upshot: "SOLUTION.TXT",
    .garret: "007", .quack: quack,
    .bloom: "WALLPAPER.BMP",
    .scrawl: "README.TXT",
    .epilogue: "README.TXT",
    .reply: "SOLUTION.TXT",
    .history: "History", .shelf: "History",
    .stacks: "History", .depot: "History",
    .loft: "History", .larder: "005",
    .mound: "History", .attic: "006",
    .archive: "001", .annals: "002",
    .vault: "003", .cellar: "004",
    .drive: "C:",
    .tidy: "README.TXT",
    .pending: "README.TXT",
    .notice: "README.TXT",
    .frost: "WALLPAPER.BMP",
    .finding: "SOLUTION.TXT",
    .mess: "README.TXT",
    .smudge: "README.TXT",
    .leaves: "WALLPAPER.BMP",
    .deed: deed,
    .answer: "SOLUTION.TXT",
    .jotting: "README.TXT",
    .sunrise: "WALLPAPER.BMP",
    .sweeper: sweeper,
    .verdict: "SOLUTION.TXT",
    .note: "README.TXT", .memo: "README.TXT",
    .closing: "README.TXT",
    .finale: "README.TXT",
    .original: "README.TXT",
    .copy: "README.TXT", .hint: "README.TXT",
    .picture: "WALLPAPER.BMP",
    .dusk: "WALLPAPER.BMP",
    .midnight: "WALLPAPER.BMP",
    .setup: setup,
    .upgrade: "TASKBAR.EXE",
    .bin: bin,
    .solution: "SOLUTION.TXT",
    .outcome: "SOLUTION.TXT",
    .result: "SOLUTION.TXT",
  ]

  func children(of page: ScreenID)
    -> [ScreenID] {
    guard contains(page) else {
      return []
    }
    switch page {
    case .root:
      var items: [ScreenID] = [
        .programs, shelf,
      ]
      if cluttered {
        items.append(.junk)
      }
      if contains(.jar) {
        items.append(.jar)
      }
      if contains(.deed) {
        items.append(.deed)
      }
      if notes != nil {
        items.append(.notes)
      }
      return items
    case .programs:
      return installs.map(\.folder)
    case _ where page.installedFolder:
      return installs
        .filter { $0.folder == page }
        .map(\.file)
    case .jar:
      return (jarred ? [.pest] : [])
        + (champion ? [.gnat] : [])
    case .trash:
      return binned ? [.sweeper] : []
    default:
      return Self.shelves[page] ?? []
    }
  }

  /// C:\History. It gains a folder, and
  /// so a new picture, with each level.
  private var shelf: ScreenID {
    switch level {
    case 2:
      .history
    case 3:
      .shelf
    case 4:
      .stacks
    case 5:
      .depot
    case 6:
      .loft
    case 7:
      .mound
    case 8:
      .heap
    default:
      .trove
    }
  }

  /// The folder a file or folder sits in.
  /// Windows opened from the desktop, and
  /// the menu, have none.
  func parent(of page: ScreenID)
    -> ScreenID? {
    switch page {
    case .archive, .annals, .vault,
      .cellar, .larder, .attic, .garret,
      .nook:
      shelf
    case _ where page.installedFolder:
      contains(page) ? .programs : nil
    case _ where page.installedFile:
      contains(page)
        ? page.install?.folder : nil
    case .notes:
      notes == nil ? nil : .root
    default:
      Self.parents[page]
    }
  }

  func path(of page: ScreenID) -> String {
    let past = "C:\\History"
    switch page {
    case _ where page.installedFolder:
      return path(of: .programs) + "\\"
        + (page.install?.names.folder ?? "")
    case .programs:
      return "C:\\" + folder
    case .jar:
      return "C:\\" + Self.jar
    case .history, .shelf, .stacks,
      .depot, .loft, .mound, .heap,
      .trove:
      return past
    case .archive:
      return past + "\\001"
    case .annals:
      return past + "\\002"
    case .vault:
      return past + "\\003"
    case .cellar:
      return past + "\\004"
    case .larder:
      return past + "\\005"
    case .attic:
      return past + "\\006"
    case .garret:
      return past + "\\007"
    case .nook:
      return past + "\\008"
    default:
      return "C:\\"
    }
  }

  /// A file's or folder's name, which is
  /// never translated. Paths and typed
  /// answers depend on it. File Explorer's
  /// shortcut and the Recycle Bin have
  /// none.
  func name(of item: ScreenID) -> String? {
    switch item {
    case _ where item.installedFolder:
      item.install?.names.folder
    case _ where item.installedFile:
      item.install?.names.file
    case .programs:
      folder
    case .pest:
      fly
    case .gnat:
      second
    default:
      Self.names[item]
    }
  }
}
