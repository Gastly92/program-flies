/// Which pages the disk can show, and
/// where opening something leads.
extension Volume {
  func contains(_ page: ScreenID) -> Bool {
    switch page {
    case _ where page.install != nil:
      installs.contains {
        $0.folder == page || $0.file == page
      }
    // A desktop and its README show on a
    // visit too.
    case _ where page.desk != nil:
      page.desk == spot
    case .setup, .installing, .ready:
      level == 1
    case .menu, .denied, .rename, .levels,
      .reset, .erase, .solved, .replay,
      .depart:
      true
    case .swarm, .pest:
      level == 2
    case .jar:
      level > 1
        && (jarred || champion || ace)
    case .junk, .full, .drive, .confirm:
      cluttered
    case .fault:
      level == 2 && !fixed
    case .upgrade, .fitting, .fitted:
      level == 2 && fixed
    case .root, .programs, .facts:
      level > 1
    // The list of levels, pictured from
    // one played again.
    case .start, .scatter, .revisit:
      level == 3
    case .temp:
      level > 2
    case .bin, .binning, .binned:
      level == 3 && !cluttered
    case .trash:
      level > 3
    case .sweep:
      level == 4
    case .lost:
      binned
    case .sweeper, .loading, .loaded,
      .emptied, .found:
      level == 4 && restored
    case .flurry, .tools, .hectic, .stow:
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
      .stung, .gnat:
      level > 4
    case .halting, .booting, .reveal,
      .suite:
      level == 6
    case .robot, .wrong:
      level == 6 && !unlocked
    case .helper, .wiring, .wired:
      level == 6 && unlocked
    case .blank, .notes, .busy, .deed:
      level > 5
    default:
      newest(page)
    }
  }

  /// The same, for pages from 007 on.
  private func newest(_ page: ScreenID)
    -> Bool {
    switch page {
    case .gale:
      level == 7
    case .chat, .quack, .dosing, .dosed:
      level == 7 && !infected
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
    case .squall, .skeptic:
      level == 8
    case .mage, .knock, .naming, .banish,
      .flunk, .unset:
      stopped
    case .easel, .priming, .primed:
      level == 8 && timed
    case .adept:
      haunted && timed
    case .paint, .doodle:
      level > 8
    default:
      foggy(page)
    }
  }

  /// The same, for pages from 009 on.
  private func foggy(_ page: ScreenID)
    -> Bool {
    switch page {
    case .drift, .terminal, .tock:
      level == 9
    case .refused:
      captive
    case .studio:
      level == 9 && guided
    case .help, .void, .myth, .quarantine:
      guided
    case .missing, .jailed, .dossier,
      .retort, .parole:
      guided && captive
    case .settled:
      guided && !captive
    case .thanks, .snooze, .dozing, .dozed:
      level == 9 && rescued
    default:
      party(page)
    }
  }

  /// The same, for pages from 010 on.
  private func party(_ page: ScreenID)
    -> Bool {
    switch page {
    case .present, .gift, .dealing, .dealt,
      .vague:
      gifted
    case .hazy:
      level == 10 && !gifted
    case .party, .lineup, .games, .cards,
      .chosen, .triumph, .moth:
      level > 10
    default:
      // The screen saver, on 010.
      level > 9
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
  /// then to be activated, then only
  /// talks. Paint's installer wants the
  /// time, and the wizard in the clock
  /// sets it only once. The screen
  /// saver's wants the robot back, and
  /// does not say so.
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
      captive ? .tock : timed ? sage : .mage
    case .snooze:
      captive ? .refused : .snooze
    case .missing:
      captive ? .missing : .settled
    default:
      target
    }
  }

  /// What the wizard says once the clock
  /// is set. On 010 he tries to remember
  /// 001, also when he is there.
  private var sage: ScreenID {
    if level != 10 {
      return .adept
    }
    return gifted ? .vague : .hazy
  }

  /// What the robot has to say. It asks
  /// for its key, then to be activated,
  /// then only talks. In quarantine it
  /// cannot run.
  private var robot: ScreenID {
    if captive {
      return .jailed
    }
    if level > 9 {
      return .vigil
    }
    if level > 8 {
      return .thanks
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
  /// Documents and folders open with one
  /// tap. Programs need two.
  var taps: Int {
    switch self {
    case _ where installedFile:
      2
    case .setup, .root, .upgrade, .bin,
      .sweeper, .game, .quack, .easel,
      .snooze, .gift, .cards:
      2
    default:
      1
    }
  }

  /// The level whose desktop this is, or
  /// whose README.
  var desk: Int? {
    switch self {
    case .desktop, .note:
      1
    case .second, .memo:
      2
    case .third, .closing:
      3
    case .fourth, .tidy:
      4
    case .fifth, .pending:
      5
    case .sixth, .mess:
      6
    case .seventh, .finale:
      7
    case .eighth, .tardy:
      8
    case .ninth, .hush:
      9
    case .tenth, .epilogue:
      10
    case .eleventh, .coda:
      11
    default:
      nil
    }
  }

  /// Dialogs that belong to whatever
  /// was showing before them.
  var modal: Bool {
    switch self {
    case .menu, .rename, .denied, .confirm,
      .busy, .hectic, .levels, .reset,
      .erase, .solved, .replay, .depart:
      true
    default:
      false
    }
  }

  /// An installer's last page.
  var installed: Bool {
    self == .ready || self == .fitted
      || self == .binned || self == .loaded
      || self == .wired || self == .dosed
      || self == .primed || self == .dozed
      || self == .dealt
  }

  /// The first page of the installer this
  /// is a page of. The robot's has none.
  var opener: ScreenID? {
    switch self {
    case .setup, .installing, .ready:
      .setup
    case .upgrade, .fitting, .fitted:
      .upgrade
    case .bin, .binning, .binned:
      .bin
    case .sweeper, .loading, .loaded:
      .sweeper
    case .quack, .dosing, .dosed:
      .quack
    case .easel, .priming, .primed:
      .easel
    case .snooze, .dozing, .dozed:
      .snooze
    case .gift, .dealing, .dealt:
      .gift
    default:
      nil
    }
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
    case .dozing:
      .dozed
    case .lull:
      .tenth
    case .dealing:
      .dealt
    case .party:
      .eleventh
    case .swarm:
      .second
    case .scatter:
      .third
    default:
      nil
    }
  }
}
