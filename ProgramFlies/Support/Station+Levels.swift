import Foundation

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

  /// Whether `level` was solved: a star
  /// in the list.
  func solved(_ level: Int) -> Bool {
    level < reached
  }

  /// Only puzzle progress that would be
  /// lost counts. The flies and notes
  /// follow the player across levels.
  var replayChanged: Bool {
    guard let parked else {
      return false
    }
    let fresh = parked.past(volume.level)
    return volume.folder != fresh.folder
      || volume.cleared != fresh.cleared
      || volume.restored != fresh.restored
      || volume.unlocked != fresh.unlocked
      || volume.infected != fresh.infected
      || volume.timed != fresh.timed
      || !code.isEmpty
  }

  /// Ask only on the current replay.
  func visit(_ level: Int) -> () -> Void {
    {
      guard self.page == .levels,
        !self.replayPrompt
      else {
        return
      }
      if level == self.volume.level,
        self.replayChanged {
        self.replayPrompt = true
        return
      }
      self.shift(to: level)
      self.arrive()
    }
  }

  func restartReplay() {
    guard page == .levels, replayPrompt,
      parked != nil
    else {
      return
    }
    shift(to: volume.level)
    arrive()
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
