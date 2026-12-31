import Foundation

/// How a level change moves (`SwarmView`).
extension Station {
  /// How many seconds a change to `level`
  /// takes. On 010 someone also has to
  /// turn on the lights.
  static func glide(_ level: Int)
    -> Double {
    level > 9 ? 1.6 : 1
  }

  /// How far strip `row` of the old scene
  /// has been pushed after `time` seconds,
  /// as a part of the screen's width. They
  /// go one after another from the top,
  /// each slow at first, and all are gone
  /// after a second.
  static func pushed(
    _ row: Int, _ time: Double
  ) -> Double {
    let late = Double(row) * 0.035
    let part = (time - late) / 0.6
    let unit = min(1, max(0, part))
    return unit * unit * 1.2
  }

  /// How far the lights are up on 010
  /// after `time` seconds, from 0 to 1.
  static func lit(_ time: Double)
    -> Double {
    let part = (time - 0.4) / 1.1
    let unit = min(1, max(0, part))
    return unit * unit * (3 - 2 * unit)
  }
}
