import SwiftUI

/// The levels reached. A solved one is a
/// place to visit: today's computer on
/// its desktop, with its README. From
/// there it can be played again, as it
/// was first found. That saves nothing
/// but what every level shares: the
/// flies and Notepad's page. The game
/// itself waits (`parked`) on the last
/// level reached.
extension Station {
  /// The last level reached.
  var reached: Int {
    (parked ?? volume).level
  }

  /// Whether `level` was solved: it has
  /// a check in the list.
  func solved(_ level: Int) -> Bool {
    level < volume.level
  }

  /// Whether `level` is out of reach
  /// while an earlier one is played
  /// again.
  func locked(_ level: Int) -> Bool {
    level > volume.level
  }

  /// "001", the same in every language.
  static func digits(_ level: Int)
    -> String {
    String(format: "%03d", level)
  }

  /// The number of the level played
  /// again.
  var rerun: String {
    Self.digits(volume.level)
  }

  /// The number of the later level asked
  /// for meanwhile.
  var wanted: String {
    Self.digits(bound)
  }

  /// What sits beside the level's badge:
  /// a mark that the level is played
  /// again, or that it is solved. The
  /// level in play has none.
  var tag: ScreenID? {
    if parked != nil {
      return .replay
    }
    return volume.away == nil
      ? nil : .solved
  }

  /// The page of the list `level` is on.
  static func album(of level: Int) -> Int {
    (level - 1) / 9
  }

  /// How many pages of nine there are, up
  /// to the last level reached.
  var albums: Int {
    Self.album(of: reached) + 1
  }

  /// Turns the list's pages, one back or
  /// one on.
  func flip(_ step: Int) -> () -> Void {
    {
      let next = self.album + step
      guard (0..<self.albums)
        .contains(next)
      else { return }
      withAnimation(.snappy) {
        self.album = next
      }
    }
  }

  /// Turns a page when a finger went more
  /// sideways than up or down.
  func swipe<Pull>(
    _ pull: KeyPath<Pull, CGSize>
  ) -> (Pull) -> Void {
    { drag in
      let way = drag[keyPath: pull]
      guard abs(way.width) > 40,
        abs(way.width) > abs(way.height)
      else { return }
      self.flip(way.width < 0 ? 1 : -1)()
    }
  }

  /// A level picked in the list: straight
  /// there, back or forward, with nothing
  /// asked. One out of reach asks first.
  func visit(_ level: Int) -> () -> Void {
    {
      guard self.page == .levels else {
        return
      }
      guard !self.locked(level) else {
        self.bound = level
        self.open(.depart)
        return
      }
      self.roam(to: level)
      self.arrive()
    }
  }

  /// Shows the desktop of `level`: a
  /// solved one's, or the level's own.
  /// Where the player is is saved, so a
  /// relaunch finds it.
  func roam(to level: Int) {
    let away = level < volume.level
    volume.away = away ? level : nil
    if away {
      ledger.keep(level, Ledger.desk)
    } else {
      ledger.drop(Ledger.desk)
    }
  }

  /// Play Again, on a solved level: it
  /// starts as it was first found.
  func replay() {
    guard page == .solved,
      let level = volume.away
    else { return }
    shift(to: level)
    arrive()
  }

  /// Stop Replay: back to the game,
  /// where it was left.
  func resume() {
    guard parked != nil else {
      return
    }
    shift(to: reached)
    arrive()
  }

  /// The same, and on to the later level
  /// that was asked for.
  func depart() {
    guard page == .depart else {
      return
    }
    shift(to: reached)
    roam(to: bound)
    arrive()
  }

  /// Changes the game in play: to `level`
  /// as it was first found, or back to
  /// the game itself. Which is saved, so
  /// a relaunch finds it.
  func shift(to level: Int) {
    var live = parked ?? volume
    live.adopt(volume)
    live.away = nil
    let home = level >= live.level
    volume = home ? live : live.past(level)
    parked = home ? nil : live
    ledger.drop(Ledger.desk)
    if home {
      ledger.drop(Ledger.spot)
    } else {
      ledger.keep(level, Ledger.spot)
    }
  }

  /// The level in play, from its start:
  /// no windows, and nothing half typed.
  func arrive() {
    code = ""
    perch = 1
    bids = 0
    shelf = 0
    panes = []
    open(volume.home)
    settle()
    notice = .balloon
  }

  /// What a level has ready when it
  /// shows: on 005 the windows left open,
  /// and on 007 the pop-ups the flies
  /// left.
  func settle() {
    let sick = panes.contains(
      where: \.page.popup
    )
    if volume.plagued, !sick {
      relapse()
    }
    strew()
  }

  /// Saves that a puzzle is solved. A
  /// level played again saves nothing.
  func log(_ key: String) {
    if parked == nil {
      ledger.keep(true, key)
    }
  }

  /// The next level, saved under `key`,
  /// on its own desktop wherever the
  /// player was. From a level played
  /// again it is one reached before, as
  /// it was left or first found.
  func climb(_ key: String) {
    left = volume.spot
    guard parked != nil else {
      ledger.keep(true, key)
      volume.level += 1
      roam(to: volume.level)
      return
    }
    shift(to: volume.level + 1)
  }
}
