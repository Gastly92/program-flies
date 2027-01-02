/// One installed program, in the order
/// the computer earns them. Its file is
/// separate from its setup and shortcut.
/// Opening the file runs the program.
/// File Explorer, the taskbar and the
/// antivirus are running already and say
/// so: their files are the pages that do.
struct Install: Sendable {
  let folder: ScreenID
  let file: ScreenID
  let names: (folder: String, file: String)
  let bytes: Int
  let launch: ScreenID

  static let all = [
    Self(
      folder: .explorerDir,
      file: .explorerExe,
      names: (
        "File Explorer", "EXPLORER.EXE"
      ),
      bytes: 1_474_560,
      launch: .explorerExe
    ),
    Self(
      folder: .taskbarDir,
      file: .taskbarExe,
      names: ("Taskbar", "TASKBAR.EXE"),
      bytes: 409_600,
      launch: .taskbarExe
    ),
    Self(
      folder: .recycleDir,
      file: .recycleExe,
      names: ("Recycle Bin", Volume.bin),
      bytes: Volume.need,
      launch: .trash
    ),
    Self(
      folder: .sweeperDir,
      file: .sweeperExe,
      names: (
        "Fly Sweeper", Volume.sweeper
      ),
      bytes: 286_720,
      launch: .game
    ),
    Self(
      folder: .notepadDir,
      file: .notepadExe,
      names: ("Notepad", "NOTEPAD.EXE"),
      bytes: 69_632,
      launch: .notes
    ),
    Self(
      folder: .robotDir,
      file: .robotExe,
      names: ("Robot", "ROBOT.EXE"),
      bytes: 819_200,
      launch: .robot
    ),
  ]

  static let virus = Self(
    folder: .antivirusDir,
    file: .antivirusExe,
    names: (
      "TotallySafe Antivirus",
      "ANTIVIRUS.EXE"
    ),
    bytes: 3_000_000,
    launch: .antivirusExe
  )

  /// 008 installs Paint, after the
  /// antivirus.
  static let paint = Self(
    folder: .paintDir,
    file: .paintExe,
    names: ("Paint", "PAINT.EXE"),
    bytes: 344_064,
    launch: .paint
  )

  /// 009 installs the screen saver.
  static let saver = Self(
    folder: .saverDir,
    file: .saverExe,
    names: ("Screen Saver", Volume.saver),
    bytes: 163_840,
    launch: .saver
  )

  /// 010 installs Solitaire.
  static let solitaire = Self(
    folder: .solitaireDir,
    file: .solitaireExe,
    names: ("Solitaire", Volume.cards),
    bytes: 180_224,
    launch: .cards
  )
}

extension ScreenID {
  var install: Install? {
    let extra = [
      Install.virus, Install.paint,
      Install.saver, Install.solitaire,
    ]
    return (Install.all + extra).first {
      $0.folder == self || $0.file == self
    }
  }

  var installedFile: Bool {
    install?.file == self
  }

  var installedFolder: Bool {
    install?.folder == self
  }
}

extension Volume {
  /// The existing receipts determine
  /// level and infected. No extra saves
  /// are needed for the installed files.
  var installs: [Install] {
    Array(Install.all.prefix(level - 1))
      + (infected ? [Install.virus] : [])
      + (level > 8 ? [Install.paint] : [])
      + (level > 9 ? [Install.saver] : [])
      + (level > 10 ? [.solitaire] : [])
  }
}
