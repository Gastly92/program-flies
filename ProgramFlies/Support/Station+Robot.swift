/// How the robot asks for attention: with
/// a balloon, a red dot or not at all.
enum Notice {
  case balloon, dot, quiet
}

/// The robot by the clock.
extension Station {
  /// The balloon is there until something
  /// opens, the dot until the robot does.
  func heed(_ page: ScreenID) {
    switch page {
    case .robot, .wrong, .helper, .chat,
      .alarm, .tally, .vigil, .skeptic:
      notice = .quiet
    case _ where notice == .balloon
      && page != volume.home
      && !page.popup:
      notice = .dot
    default:
      break
    }
  }

  /// OK, on the robot's question. The
  /// right key is saved at once, and the
  /// robot can be installed.
  func enter() {
    guard page == .robot || page == .wrong
    else {
      return
    }
    guard Volume.opens(code) else {
      open(.wrong)
      return
    }
    ledger.keep(true, Ledger.unlocked)
    volume.unlocked = true
    code = ""
    open(.helper)
  }
}
