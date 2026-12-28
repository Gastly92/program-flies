/// Which pages the disk can show, and
/// where opening something leads.
extension Volume {
  func contains(_ page: ScreenID) -> Bool {
    switch page {
    case _ where page.install != nil:
      installs.contains {
        $0.folder == page || $0.file == page
      }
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
      .archive, .original, .picture,
      .solution:
      level > 1
    case .third, .closing, .start, .scatter,
      .shelf:
      level == 3
    case .bin, .binning, .binned:
      level == 3 && !cluttered
    case .annals, .dusk, .copy, .outcome:
      level > 2
    case .trash, .vault, .hint, .midnight,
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
    case .game, .crowded, .cleared,
      .stung, .gnat, .cellar, .sunrise,
      .jotting, .verdict:
      level > 4
    case .halting, .booting, .reveal,
      .sixth, .mess, .loft, .suite:
      level == 6
    case .robot, .wrong:
      level == 6 && !unlocked
    case .helper, .wiring, .wired:
      level == 6 && unlocked
    case .blank, .notes, .busy, .deed,
      .larder, .frost, .notice, .finding:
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
    case .attic, .leaves, .smudge, .answer:
      level > 6
    case _ where page.popup:
      plagued
    case .outbreak, .pile, .offer, .alarm,
      .tally:
      plagued
    default:
      latest(page)
    }
  }

  /// The same, for pages from 008 on.
  private func latest(_ page: ScreenID)
    -> Bool {
    switch page {
    case .squall, .eighth, .tardy, .heap,
      .skeptic:
      level == 8
    case .mage, .planet, .knock, .naming,
      .banish, .flunk, .unset:
      stopped
    case .easel, .priming, .primed:
      level == 8 && timed
    case .adept:
      haunted && timed
    case .garret, .bloom, .scrawl, .reply:
      level > 7
    default:
      // The newest level's.
      level > 8
    }
  }

  /// Where opening `target` leads. The
  /// taskbar installer only runs once the
  /// programs folder has the right name,
  /// and the Recycle Bin's only with room
  /// on the disk. Nothing opens inside
  /// the Recycle Bin. None installs
  /// twice: an installer is gone with its
  /// level. The robot asks for its key,
  /// then to be installed, then only
  /// talks. Paint's installer wants the
  /// time, and the wizard in the clock
  /// sets it only once.
  func route(_ target: ScreenID)
    -> ScreenID {
    if target.installedFile,
      contains(target),
      let launch = target.install?.launch {
      return launch == .robot
        ? robot : launch
    }
    return switch target {
    case .upgrade:
      fixed ? .upgrade : .fault
    case .bin:
      cluttered ? .full : .bin
    case .sweeper:
      binned ? .lost : .sweeper
    case .robot:
      robot
    case .easel:
      stopped ? .unset : .easel
    case .mage:
      timed ? .adept : .mage
    default:
      target
    }
  }

  /// What the robot has to say. It asks
  /// for its key, then to be installed,
  /// then only talks.
  private var robot: ScreenID {
    if level > 8 {
      return .vigil
    }
    if level > 7 {
      return .skeptic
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
      || self == .garret || self == .nook
  }

  /// Documents and folders open with one
  /// tap. Programs need two.
  var taps: Int {
    switch self {
    case _ where installedFile:
      2
    case .setup, .root, .upgrade, .bin,
      .sweeper, .game, .quack, .easel:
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
      || self == .primed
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
    case .priming:
      .primed
    case .drift:
      .ninth
    case .swarm:
      .second
    case .scatter:
      .third
    default:
      nil
    }
  }
}
