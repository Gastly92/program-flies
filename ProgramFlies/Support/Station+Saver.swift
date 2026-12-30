import CoreGraphics
import Foundation

/// The screen saver, from 010 on: it
/// starts when opened, and by itself once
/// nothing is touched for a while.
extension Station {
  /// How many seconds that is. The app
  /// leaves the phone's own lock alone:
  /// one set to lock sooner never shows
  /// the screen saver by itself.
  static let calm = 60

  /// Whether the screen saver is there
  /// to start by itself.
  var drowsy: Bool {
    volume.level > 9 && !asleep
  }

  /// Counts seconds from none on `alert`:
  /// the app is in front, and VoiceOver,
  /// whose gestures are not touches the
  /// app sees, is off. A second cut short
  /// does not count.
  func watch(alert: Bool) async {
    lull = 0
    while alert, !frozen {
      let slept: Void? = try? await Task
        .sleep(for: .seconds(1))
      guard slept != nil, !Task.isCancelled
      else { return }
      nod()
    }
  }

  /// A second went by.
  func nod() {
    guard drowsy else {
      lull = 0
      return
    }
    lull += 1
    if lull >= Self.calm {
      started = false
      offered = nil
      asleep = true
    }
  }

  /// A touch, or anything that changed.
  func stir() {
    lull = 0
  }

  /// The touch that ends the screen
  /// saver does nothing else.
  func wake() {
    lull = 0
    asleep = false
  }

  /// How bright a lot of stars in 010's
  /// window is at time `now`. They fade
  /// in and out slowly, and never flash.
  static func shine(
    _ lot: Int, _ now: Date
  ) -> Double {
    let time = now
      .timeIntervalSinceReferenceDate
    return 0.6 + 0.4
      * sin(time * 1.6 + Double(lot) * 2.4)
  }

  /// Where a fly is on the dark screen at
  /// time `now`, as parts of its width
  /// and height. Each keeps its own slow
  /// path.
  static func flight(
    _ fly: Int, _ now: Date
  ) -> CGPoint {
    let time = now
      .timeIntervalSinceReferenceDate
    let nth = Double(fly)
    let speed = 0.05 + nth * 0.007
    return CGPoint(
      x: 0.5 + 0.44
        * sin(time * speed + nth * 2.4),
      y: 0.5 + 0.46
        * cos(time * speed * 0.7 + nth)
    )
  }
}
