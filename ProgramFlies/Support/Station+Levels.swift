import SwiftUI

/// The levels reached, and going back to
/// one. An earlier level plays again as
/// it was first found, and saves nothing
/// but what every level shares: the
/// flies and Notepad's page. The game
/// itself waits (`parked`) on the last
/// level reached.
extension Station {
  /// The last level reached.
  var reached: Int {
    (parked ?? volume).level
  }

  /// Whether `level` was solved: its
  /// picture shows in the list.
  func solved(_ level: Int) -> Bool {
    level < reached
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
  /// asked.
  func visit(_ level: Int) -> () -> Void {
    {
      guard self.page == .levels else {
        return
      }
      self.shift(to: level)
      self.arrive()
    }
  }

  /// Changes the level in play to one
  /// reached before. Where the player is
  /// is saved, so a relaunch finds it.
  func shift(to level: Int) {
    var live = parked ?? volume
    live.adopt(volume)
    let home = level >= live.level
    volume = home ? live : live.past(level)
    parked = home ? nil : live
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

  /// The next level, saved under `key`.
  /// From a level played again it is one
  /// reached before, as it was left or
  /// first found.
  func climb(_ key: String) {
    guard parked != nil else {
      ledger.keep(true, key)
      volume.level += 1
      return
    }
    shift(to: volume.level + 1)
  }
}
