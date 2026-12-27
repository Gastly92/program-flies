/// Which pages the disk can show, and
/// where opening something leads.
extension Volume {
  func contains(_ page: ScreenID) -> Bool {
    if let install = page.install {
      return installs.contains {
        $0.folder == install.folder
      }
    }
    return switch page {
    case .desktop, .note, .setup,
      .installing, .ready:
      level == 1
    case .menu, .denied, .rename, .reset:
      true
    case .second, .memo, .swarm, .history,
      .pest:
      level == 2
    case .jar:
      level > 1 && (jarred || champion)
    case .junk, .full, .drive, .confirm:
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
    case .sweeper, .loading, .loaded,
      .emptied:
      level == 4 && restored
    case .flurry, .fifth, .pending, .tools,
      .depot, .hectic, .stow:
      level == 5
    default:
      late(page)
    }
  }

  /// The same, for pages from 005 on.
  private func late(_ page: ScreenID)
    -> Bool {
    switch page {
    case .owned, .game, .crowded, .cleared,
      .stung, .gnat, .cellar, .sunrise,
      .jotting,
      .twin, .shell, .casing, .verdict:
      level > 4
    case .halting, .booting, .reveal,
      .sixth, .mess, .loft, .suite:
      level == 6
    case .robot, .wrong:
      level == 6 && !unlocked
    case .helper, .wiring, .wired:
      level == 6 && unlocked
    case .blank, .notes, .busy, .deed,
      .larder, .frost, .notice, .trio,
      .peel, .rind, .pith, .finding:
      level > 5
    default:
      newest(page)
    }
  }

  /// The same, for pages from 007 on.
  private func newest(_ page: ScreenID)
    -> Bool {
    switch page {
    case .gale, .seventh, .finale, .mound:
      level == 7
    case .chat, .quack, .dosing, .dosed:
      level == 7 && !infected
    case .attic, .leaves, .smudge, .quad,
      .stub, .chip, .shard, .answer:
      level > 6
    case _ where page.popup:
      plagued
    case .outbreak, .pile, .offer, .alarm,
      .tally:
      plagued
    default:
      // The newest level's.
      level > 7
    }
  }

  /// Where opening `target` leads. The
  /// taskbar installer only runs from a
  /// folder with the right name, and the
  /// Recycle Bin's only with room on the
  /// disk. Nothing opens inside the
  /// Recycle Bin. None installs twice.
  /// The robot asks for its key, then to
  /// be installed, then only talks.
  func route(_ target: ScreenID)
    -> ScreenID {
    if target.installedFile,
      contains(target),
      let launch = target.install?.launch {
      return launch == .robot
        ? robot : launch
    }
    return switch target {
    case .upgrade where level > 2:
      .present
    case .upgrade:
      fixed ? .upgrade : .fault
    case .bin where level > 3:
      .settled
    case .bin:
      cluttered ? .full : .bin
    case .sweeper where level > 4:
      .owned
    case .sweeper:
      binned ? .lost : .sweeper
    case .robot:
      robot
    default:
      target
    }
  }

  /// What the robot has to say. It asks
  /// for its key, then to be installed,
  /// then only talks.
  private var robot: ScreenID {
    if level > 7 {
      return .vigil
    }
    if plagued {
      return looted ? .tally : .alarm
    }
    if level > 6 {
      return .chat
    }
    return unlocked ? .helper : .robot
  }
}

extension ScreenID {
  /// A finished level's folder.
  var sealed: Bool {
    self == .archive || self == .annals
      || self == .vault || self == .cellar
      || self == .larder || self == .attic
      || self == .garret
  }

  /// Documents and folders open with one
  /// tap. Programs need two.
  var taps: Int {
    switch self {
    case _ where installedFile:
      2
    case .setup, .root, .upgrade, .package,
      .relic, .bin, .husk, .crate, .sweeper,
      .shell, .casing, .game, .peel, .rind,
      .pith, .stub, .chip, .shard, .quack,
      .dud, .nub, .bit, .sliver:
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
      || self == .reset || self == .busy
      || self == .hectic
  }

  /// An installer's last page.
  var installed: Bool {
    self == .ready || self == .fitted
      || self == .binned || self == .loaded
      || self == .wired || self == .dosed
  }

  /// The computer is restarting: no
  /// desktop, only a dark screen.
  var dark: Bool {
    self == .halting || self == .booting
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
    case .loading:
      .loaded
    case .flurry:
      .fifth
    case .halting:
      .booting
    case .booting:
      .reveal
    case .reveal:
      .sixth
    case .wiring:
      .wired
    case .gale:
      .seventh
    case .dosing:
      .dosed
    case .squall:
      .eighth
    case .swarm:
      .second
    case .scatter:
      .third
    default:
      nil
    }
  }
}
