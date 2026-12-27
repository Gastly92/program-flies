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
      .picture, .original, .package,
      .solution,
    ],
    .annals: [
      .dusk, .copy, .replica, .outcome,
    ],
    .replica: [.relic],
    .vault: [
      .midnight, .hint, .mirror, .result,
    ],
    .mirror: [.husk, .crate],
    .depot: [
      .archive, .annals, .vault, .cellar,
    ],
    .cellar: [
      .sunrise, .jotting, .twin, .verdict,
    ],
    .twin: [.shell, .casing],
    .loft: [
      .archive, .annals, .vault, .cellar,
      .larder,
    ],
    .larder: [
      .frost, .notice, .trio, .finding,
    ],
    .trio: [.peel, .rind, .pith],
    .mound: [
      .archive, .annals, .vault, .cellar,
      .larder, .attic,
    ],
    .attic: [
      .leaves, .smudge, .quad, .answer,
    ],
    .quad: [.stub, .chip, .shard],
    .heap: [
      .archive, .annals, .vault, .cellar,
      .larder, .attic, .garret,
    ],
    .garret: [
      .bloom, .scrawl, .dud, .quint,
      .reply,
    ],
    .quint: [.nub, .bit, .sliver],
  ]

  private static let parents: [
    ScreenID: ScreenID
  ] = [
    .programs: .root, .history: .root,
    .shelf: .root, .stacks: .root,
    .depot: .root, .loft: .root,
    .mound: .root, .heap: .root,
    .bloom: .garret, .scrawl: .garret,
    .dud: .garret, .quint: .garret,
    .reply: .garret,
    .nub: .quint, .bit: .quint,
    .sliver: .quint,
    .jar: .root, .junk: .root,
    .fault: .programs, .present: .programs,
    .full: .programs, .settled: .programs,
    .owned: .programs, .lost: .trash,
    .deed: .root,
    .original: .archive, .package: .archive,
    .picture: .archive, .solution: .archive,
    .dusk: .annals, .copy: .annals,
    .replica: .annals, .outcome: .annals,
    .relic: .replica,
    .midnight: .vault, .hint: .vault,
    .mirror: .vault, .result: .vault,
    .husk: .mirror, .crate: .mirror,
    .sunrise: .cellar, .jotting: .cellar,
    .twin: .cellar, .verdict: .cellar,
    .shell: .twin, .casing: .twin,
    .frost: .larder, .notice: .larder,
    .trio: .larder, .finding: .larder,
    .peel: .trio, .rind: .trio,
    .pith: .trio,
    .leaves: .attic, .smudge: .attic,
    .quad: .attic, .answer: .attic,
    .stub: .quad, .chip: .quad,
    .shard: .quad,
  ]

  private static let names: [
    ScreenID: String
  ] = [
    .jar: jar, .junk: junk,
    .replica: original, .mirror: renamed,
    .twin: renamed, .trio: renamed,
    .quad: renamed, .notes: notes,
    .quint: renamed, .heap: "History",
    .garret: "007", .quack: quack,
    .dud: quack,
    .bloom: "WALLPAPER.BMP",
    .scrawl: "README.TXT",
    .epilogue: "README.TXT",
    .nub: "TASKBAR.EXE", .bit: bin,
    .sliver: sweeper,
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
    .peel: "TASKBAR.EXE", .rind: bin,
    .pith: sweeper,
    .finding: "SOLUTION.TXT",
    .mess: "README.TXT",
    .smudge: "README.TXT",
    .leaves: "WALLPAPER.BMP",
    .stub: "TASKBAR.EXE", .chip: bin,
    .shard: sweeper, .deed: deed,
    .answer: "SOLUTION.TXT",
    .jotting: "README.TXT",
    .sunrise: "WALLPAPER.BMP",
    .shell: "TASKBAR.EXE",
    .sweeper: sweeper, .casing: bin,
    .verdict: "SOLUTION.TXT",
    .note: "README.TXT", .memo: "README.TXT",
    .closing: "README.TXT",
    .finale: "README.TXT",
    .original: "README.TXT",
    .copy: "README.TXT", .hint: "README.TXT",
    .picture: "WALLPAPER.BMP",
    .dusk: "WALLPAPER.BMP",
    .midnight: "WALLPAPER.BMP",
    .setup: setup, .package: setup,
    .upgrade: "TASKBAR.EXE",
    .relic: "TASKBAR.EXE",
    .husk: "TASKBAR.EXE",
    .bin: bin, .crate: bin,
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
      return setups + installs.map(\.folder)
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

  /// The installers in the programs
  /// folder: one more each level. On 004
  /// Fly Sweeper's is gone until it comes
  /// back out of the Recycle Bin.
  private var setups: [ScreenID] {
    var items: [ScreenID] = [.upgrade]
    if level > 2 {
      items.append(.bin)
    }
    if level > 3, !binned {
      items.append(.sweeper)
    }
    return items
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
    default:
      .heap
    }
  }

  /// The folder a file or folder sits in.
  /// Windows opened from the desktop, and
  /// the menu, have none.
  func parent(of page: ScreenID)
    -> ScreenID? {
    switch page {
    case .archive, .annals, .vault,
      .cellar, .larder, .attic, .garret:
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
      .depot, .loft, .mound, .heap:
      return past
    case .archive:
      return past + "\\001"
    case .annals:
      return past + "\\002"
    case .vault:
      return past + "\\003"
    case .replica:
      return past + "\\002\\" + Self.original
    case .mirror:
      return past + "\\003\\" + Self.renamed
    case .cellar:
      return past + "\\004"
    case .twin:
      return past + "\\004\\" + Self.renamed
    case .larder:
      return past + "\\005"
    case .trio:
      return past + "\\005\\" + Self.renamed
    case .attic:
      return past + "\\006"
    case .quad:
      return past + "\\006\\" + Self.renamed
    case .garret:
      return past + "\\007"
    case .quint:
      return past + "\\007\\" + Self.renamed
    default:
      return "C:\\"
    }
  }

  /// History keeps each level's folder
  /// under the name it had then, however
  /// the live one is renamed later.
  ///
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
