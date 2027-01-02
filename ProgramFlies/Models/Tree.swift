/// The folders of the fictional disk:
/// what each holds, where each sits and
/// what everything is called.
extension Volume {
  private static let parents: [
    ScreenID: ScreenID
  ] = [
    .programs: .root, .temp: .root,
    .jar: .root, .junk: .temp,
    .lost: .trash, .deed: .root,
    .quarantine: .antivirusDir,
  ]

  private static let names: [
    ScreenID: String
  ] = [
    .jar: jar, .junk: junk, .temp: temp,
    .notes: notes, .easel: paint,
    .quack: quack, .drive: "C:",
    .deed: deed, .sweeper: sweeper,
    .setup: setup, .bin: bin,
    .upgrade: "TASKBAR.EXE",
    .note: "README.TXT",
    .memo: "README.TXT",
    .closing: "README.TXT",
    .tidy: "README.TXT",
    .pending: "README.TXT",
    .mess: "README.TXT",
    .finale: "README.TXT",
    .tardy: "README.TXT",
    .epilogue: "README.TXT",
    .hush: "README.TXT",
    .snooze: saver, .quarantine: jail,
    .coda: "README.TXT", .gift: cards,
  ]

  func children(of page: ScreenID)
    -> [ScreenID] {
    guard contains(page) else {
      return []
    }
    switch page {
    case .root:
      let all: [ScreenID] = [
        .programs, .temp, .jar, .deed,
        .notes,
      ]
      return all.filter {
        parent(of: $0) == .root
          && contains($0)
      }
    case .programs:
      return installs
        .sorted {
          $0.names.folder < $1.names.folder
        }
        .map(\.folder)
    case _ where page.installedFolder:
      let files = installs
        .filter { $0.folder == page }
        .map(\.file)
      let extra: [ScreenID] =
        page == .antivirusDir && guided
        ? [.quarantine] : []
      return extra + files.filter {
        parent(of: $0) == page
      }
    case .quarantine:
      return captive ? [.robotExe] : []
    case .jar:
      return (jarred ? [.pest] : [])
        + (champion ? [.gnat] : [])
        + (ace ? [.moth] : [])
    case .temp:
      return stray
    case .trash:
      return binned ? [.sweeper] : []
    default:
      return []
    }
  }

  /// What C:\TEMP holds: the flies' file
  /// on 003, and on 004 Fly Sweeper's
  /// setup, once restored. Then nothing.
  private var stray: [ScreenID] {
    if cluttered {
      return [.junk]
    }
    return contains(.sweeper)
      ? [.sweeper] : []
  }

  /// Where Fly Sweeper's setup was
  /// thrown away from, as the Recycle
  /// Bin tells it: the place Restore
  /// puts it back.
  var origin: String {
    path(of: .temp) + "\\" + Self.sweeper
  }

  /// The folder a file or folder sits in.
  /// Windows opened from the desktop, and
  /// the menu, have none.
  func parent(of page: ScreenID)
    -> ScreenID? {
    switch page {
    case _ where page.installedFolder:
      contains(page) ? .programs : nil
    case .robotExe where captive:
      .quarantine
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
    switch page {
    case _ where page.installedFolder:
      path(of: .programs) + "\\"
        + (page.install?.names.folder ?? "")
    case .programs:
      "C:\\" + folder
    case .quarantine:
      path(of: .antivirusDir) + "\\"
        + Self.jail
    case .jar:
      "C:\\" + Self.jar
    case .temp:
      "C:\\" + Self.temp
    default:
      "C:\\"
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
    case .moth:
      third
    default:
      Self.names[item]
    }
  }
}
