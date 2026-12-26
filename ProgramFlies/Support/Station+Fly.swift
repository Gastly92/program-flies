import SwiftUI

/// The ring a hold fills, and the fly.
extension Station {
  /// How full the ring around `target`
  /// is. Previews stop it part way.
  func ring(_ target: ScreenID) -> CGFloat {
    guard held == target else {
      return 0
    }
    return frozen ? 0.6 : 1
  }

  /// The ring waits a moment, so a tap
  /// shows nothing, then fills over the
  /// rest of a hold. It empties at once.
  var pace: Animation? {
    held == nil
      ? nil
      : .linear(duration: 0.55).delay(0.25)
  }

  /// Whether the fly sits on `icon`.
  func perched(_ icon: ScreenID) -> Bool {
    let icons = volume.icons
    return volume.infested
      && icons[perch % icons.count] == icon
  }

  /// Which side of its icon the fly is
  /// on. With only one icon to sit on, a
  /// shooed fly changes sides.
  var lean: CGFloat {
    volume.icons.count == 1
      && perch.isMultiple(of: 2) ? -30 : 30
  }

  /// The fly tugs at its icon: how far
  /// it has pulled at time `now`.
  func tug(_ now: Date, still: Bool)
    -> CGFloat {
    let beat = Int(
      now.timeIntervalSinceReferenceDate
        / 0.4
    )
    let rest = frozen || still
      || beat.isMultiple(of: 2)
    return rest ? 0 : 3
  }
}
