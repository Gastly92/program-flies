import SwiftUI

/// 007: the free antivirus is a virus. It
/// opens windows, the flies carry some
/// off, and the player closes the rest.
extension Station {
  /// Finish, on the antivirus's setup:
  /// saved at once, and its windows open
  /// all over the desktop.
  func infect() {
    log(Ledger.infected)
    volume.infected = true
    prune()
    scatter(Volume.popups)
    notice = .balloon
  }

  /// Whether the flies are still at it.
  var hauling: Bool {
    panes.contains(where: \.page.carried)
  }

  /// What the animation follows: the
  /// flies while they carry, else the
  /// page in front.
  var cue: ScreenID {
    hauling ? .haul : page
  }

  /// A relaunch finds the windows the
  /// flies left.
  func relapse() {
    volume.looted = true
    scatter(
      Volume.popups.filter { !$0.carried }
    )
  }

  /// Opens pop-ups here and there, the
  /// same places every time.
  func scatter(_ pages: [ScreenID]) {
    for page in pages {
      let nth = born + 1
      seat(
        page,
        at: CGSize(
          width: nth * 37 % 90 - 10,
          height: nth * 83 % 330
        )
      )
    }
    sync()
  }

  /// The flies are gone with their three.
  /// The robot counted.
  func loot() {
    panes.removeAll { $0.page.carried }
    volume.looted = true
    notice = .balloon
    step = 0
    sync()
    relieve()
  }

  /// With the last pop-up closed, 008
  /// begins, saved before the animation.
  func relieve() {
    let rest = panes.contains(
      where: \.page.popup
    )
    guard volume.plagued, !rest else {
      return
    }
    climb(Ledger.cured)
    open(.squall)
  }

  /// The loud buttons of one pop-up only
  /// raise its price.
  func haggle() {
    bids += 1
  }

  /// What that pop-up offers.
  var pitch: String {
    let price = bids * 100
    return bids == 0
      ? String(localized: """
      Congratulations! You have won a \
      free scan.
      """)
      : String(localized: """
      Thank you. Your free scan is now \
      $\(price).
      """)
  }

  /// What the robot's balloon says.
  var motto: String {
    switch volume.level {
    case 6:
      String(localized: """
        Your attention is required.
        """)
    case 7 where !volume.infected:
      String(
        localized: "FLIES. In MY computer."
      )
    case 7 where !volume.looted:
      String(localized: "Virus detected.")
    case 7:
      String(localized: """
        They took three. I counted.
        """)
    case 8 where volume.stopped:
      String(localized: """
        The clock has stopped. I did not \
        touch it.
        """)
    case 8:
      String(localized: """
        The clock runs. It was not me.
        """)
    case 9:
      String(localized: """
        Your windows have their names \
        back.
        """)
    default:
      String(localized: """
        It is quiet again. The good kind.
        """)
    }
  }
}
