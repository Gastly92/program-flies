import Foundation

/// The screen saver.
extension Station {
  /// Where a fly is at time `now`, as a
  /// share of the screen. Each has its
  /// own pace and turns at the edges.
  func drift(
    _ index: Int, _ now: Date, still: Bool
  ) -> CGPoint {
    let time = frozen || still ? 7
      : now.timeIntervalSinceReferenceDate
    let pace = Double(index % 3 + 4) / 40
    let seat = Double(index)
    return CGPoint(
      x: turn(time * pace + seat * 0.37),
      y: turn(
        time * pace * 0.7 + seat * 0.61
      )
    )
  }

  /// Runs from 0 to 1 and back again.
  private func turn(_ way: Double)
    -> CGFloat {
    let part = way
      .truncatingRemainder(dividingBy: 2)
    return part > 1 ? 2 - part : part
  }
}
