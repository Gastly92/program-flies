/// Which window a page shows in. Each
/// program has one window, named here by
/// one of its pages, and each file its
/// own.
extension ScreenID {
  /// One of the three pop-ups the flies
  /// carry off.
  var carried: Bool {
    self == .loot || self == .swag
      || self == .haul
  }

  /// One of the fake antivirus's windows.
  var popup: Bool {
    switch self {
    case .nag, .plea, .doubt, .surely,
      .maze, .fine, .stuck:
      true
    default:
      carried
    }
  }

  /// Whether its window has Close on the
  /// title bar. Some pop-ups do not.
  var closable: Bool {
    switch self {
    case .surely, .maze, .fine, .stuck:
      false
    default:
      !carried
    }
  }

  /// A desktop, or what a level change
  /// shows in its place: no window.
  private var scenic: Bool {
    switch self {
    case .desktop, .second, .third,
      .fourth, .fifth, .sixth, .seventh,
      .eighth, .ninth, .swarm, .scatter,
      .sweep, .flurry, .halting, .booting,
      .reveal, .gale, .squall, .drift,
      .lull, .tenth, .party, .eleventh:
      true
    default:
      false
    }
  }

  /// A folder File Explorer shows.
  var folder: Bool {
    switch self {
    case _ where installedFolder:
      true
    case .root, .programs, .jar, .temp,
      .quarantine:
      true
    default:
      false
    }
  }

  /// A page of an installer.
  private var wizard: Bool {
    switch self {
    case .setup, .upgrade, .bin, .sweeper,
      .quack, .wiring, .wired, .easel,
      .snooze, .gift:
      true
    default:
      sequel?.installed == true
        || installed
    }
  }

  /// A message with OK, or a menu: it
  /// goes when anything else opens.
  private var dialog: Bool {
    switch self {
    case .fault, .full, .lost, .hectic,
      .explorerExe, .taskbarExe,
      .antivirusExe, .unset, .refused,
      .jailed, .dossier:
      true
    default:
      modal
    }
  }

  /// The program a page belongs to:
  /// `.desktop` for none, `.menu` for a
  /// dialog. A file is its own, so each
  /// opens in a window of its own. The
  /// wizard keeps one for all he says.
  var app: ScreenID {
    switch self {
    case _ where scenic:
      .desktop
    case _ where dialog:
      .menu
    case _ where wizard:
      .setup
    case _ where folder:
      .root
    case .trash, .game:
      self
    case .robot, .wrong, .helper, .chat,
      .alarm, .tally, .vigil, .skeptic,
      .thanks:
      .robot
    case .surely:
      .doubt
    case _ where spell != nil:
      .mage
    case .flunk, .adept, .tock, .hazy,
      .vague:
      .mage
    case .void, .myth, .missing, .settled:
      .help
    default:
      self
    }
  }
}
