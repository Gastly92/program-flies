import Foundation

/// How long a level change has run. It
/// waits for the first frames, which take
/// longest: the new scene is drawn then,
/// and time lost there was a jump.
struct Pace {
  private var start = Date.distantPast
  private var frames = 0
  /// Seconds they were under way at the
  /// last frame drawn.
  private(set) var passed = 0.0

  /// Seconds since the flies set off, for
  /// a frame drawn at `now`.
  mutating func time(_ now: Date)
    -> Double {
    frames += 1
    if frames < 4 {
      start = now
    }
    passed = now.timeIntervalSince(start)
    return passed
  }
}

/// How a level change moves (`SwarmView`).
extension Station {
  /// Waits until the frames drawn have
  /// shown the whole change (`timer`), so a
  /// slow start never cuts it short. With
  /// Reduce Motion there is none. Should
  /// nothing be drawn for three seconds,
  /// it goes on without.
  func glided(_ reduced: Bool) async {
    var last = timer.passed
    var idle = 0
    while !reduced, last < Self.glide,
      idle < 150, !Task.isCancelled {
      try? await Task.sleep(
        for: .milliseconds(20)
      )
      idle = timer.passed > last
        ? 0 : idle + 1
      last = timer.passed
    }
    timer = Pace()
  }

  /// How far along the flies are in a
  /// frame drawn at `now`, which moves
  /// `timer`. Pictures hold them still.
  func flight(_ now: Date) -> Double {
    frozen
      ? 12 : Self.flown(timer.time(now))
  }

  /// How many seconds the flies take to
  /// change a level.
  static let glide = 1.0

  /// How far along they are after `time`
  /// seconds, of 32 steps. Each strip and
  /// fly sets off at a step of its own.
  static func flown(_ time: Double)
    -> Double {
    min(1, max(0, time / glide)) * 32
  }
}
