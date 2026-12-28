import SwiftUI

/// 008: the clock has stopped. The wizard
/// who lives in it sets it for whoever
/// passes his Magic 101.
extension Station {
  /// One of the three answers to the
  /// wizard's question.
  func answer(_ pick: Int) -> () -> Void {
    { self.judge(pick) }
  }

  /// A wrong answer starts Magic 101
  /// again. The last right one sets the
  /// clock, saved at once.
  private func judge(_ pick: Int) {
    guard let right = page.spell else {
      return
    }
    guard pick == right else {
      open(.flunk)
      return
    }
    if let next = page.lesson {
      open(next)
      return
    }
    ledger.keep(true, Ledger.clock)
    volume.timed = true
    open(.adept)
  }
}

/// The buttons in Paint's window.
extension Station {
  /// A finger on the page paints the
  /// square under it.
  func daub<Touch>(
    _ spot: KeyPath<Touch, CGPoint>
  ) -> (Touch) -> Void {
    { touch in
      self.sketch.dab(touch[keyPath: spot])
    }
  }

  /// One of the inks, or the eraser.
  func dip(_ ink: Int) -> () -> Void {
    { self.sketch.ink = ink }
  }

  /// Clear: a blank page again.
  func blank() {
    sketch.clear()
  }
}
