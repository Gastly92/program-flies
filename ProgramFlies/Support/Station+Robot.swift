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
      .alarm, .tally, .vigil, .skeptic,
      .thanks:
      notice = .quiet
    case _ where notice == .balloon
      && page != volume.home
      && !page.popup:
      notice = .dot
    default:
      break
    }
  }

  /// Whether nothing is typed for a key:
  /// OK is then greyed out.
  var keyless: Bool {
    Volume.clean(code).isEmpty
  }

  /// OK, on the robot's question. Nothing
  /// typed is no answer. The
  /// right key is saved at once, and the
  /// robot can be activated.
  func enter() {
    let asked = page == .robot
      || page == .wrong
    guard asked, !keyless else {
      return
    }
    guard Volume.opens(code) else {
      open(.wrong)
      return
    }
    log(Ledger.unlocked)
    volume.unlocked = true
    code = ""
    open(.helper)
  }
}
