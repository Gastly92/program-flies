/// The states of the game that previews
/// and snapshots show, earliest first.
extension Volume {
  private static let states = [
    Self(level: 2),
    Self(level: 1),
    Self(level: 2, folder: renamed),
    Self(level: 3, folder: renamed),
    Self(level: 2, jarred: true),
    Self(
      level: 3,
      folder: renamed,
      cleared: true
    ),
    Self(level: 4, folder: renamed),
    Self(
      level: 4,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 5,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 6,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 6,
      folder: renamed,
      restored: true,
      unlocked: true
    ),
    Self(
      level: 7,
      folder: renamed,
      restored: true
    ),
    Self(
      level: 7,
      folder: renamed,
      restored: true,
      infected: true
    ),
    Self(
      level: 8,
      folder: renamed,
      restored: true,
      infected: true
    ),
    Self(
      level: 8,
      folder: renamed,
      restored: true,
      infected: true,
      timed: true
    ),
    Self(
      level: 9,
      folder: renamed,
      restored: true,
      infected: true,
      timed: true
    ),
    Self(
      level: 9,
      folder: renamed,
      infected: true,
      timed: true,
      helped: true
    ),
    Self(
      level: 9,
      folder: renamed,
      infected: true,
      timed: true,
      helped: true,
      rescued: true
    ),
    Self(
      level: 10,
      folder: renamed,
      infected: true,
      timed: true
    ),
    visitor,
    Self(
      level: 11,
      folder: renamed,
      infected: true,
      timed: true
    ),
  ]

  /// 010, on a visit to 001.
  private static var visitor: Self {
    var disk = Self(
      level: 10,
      folder: renamed,
      infected: true,
      timed: true
    )
    disk.away = 1
    return disk
  }

  /// The earliest state of the game that
  /// can show `page`, for previews.
  init(showing page: ScreenID) {
    // Paint is pictured without the fog,
    // which changes its title.
    let clear = page == .paint
      || page == .doodle
    let match = Self.states.first {
      $0.contains(page)
        && !(clear && $0.captive)
    }
    self = match ?? Self(level: 1)
    ace = page == .moth
    champion = page == .gnat || ace
    jarred = jarred || champion
    notes = page == .notes ? Self.buzz : nil
    looted = page == .tally || page == .pile
  }
}
