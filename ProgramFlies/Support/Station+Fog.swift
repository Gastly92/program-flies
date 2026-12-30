import SwiftUI

/// 009: fog. The antivirus has put the
/// robot in quarantine, and has the
/// taskbar's menu.
extension Station {
  /// Whether the taskbar shows the virus.
  /// It goes with the terminal's window.
  var seized: Bool {
    volume.seized || panes.contains {
      $0.app == .terminal
    }
  }

  /// A tap on the virus: the flies take
  /// their menu back, in a terminal. Saved
  /// at once, so closing the window early
  /// changes nothing.
  func retake() {
    log(Ledger.menu)
    volume.helped = true
    launch(.terminal)()
  }

  /// The terminal is done: its window
  /// goes. The fly is back, which
  /// VoiceOver says.
  func vanish() {
    leave(.terminal)
    AccessibilityNotification
      .Announcement(
        String(localized: """
          The fly is back in the menu.
          """)
      )
      .post()
  }

  /// How many of the terminal's lines
  /// show. With Reduce Motion, and in
  /// previews, all of them at once.
  func typed(_ still: Bool) -> Int {
    still || frozen
      ? 6 : min(6, step / 5 + 1)
  }

  /// Properties, on the message that the
  /// robot cannot run.
  func study() {
    poked = nil
    item = .robotExe
    open(.dossier)
  }

  /// A tap on a box only the robot has a
  /// say in.
  func poke(_ box: Int) -> () -> Void {
    { self.poked = box }
  }

  /// What the robot says to that.
  var quip: String? {
    switch poked {
    case 0:
      String(localized: """
        That cannot be turned off.
        """)
    case 1:
      String(localized: """
        I was not built with one.
        """)
    case 2:
      String(localized: "Absolutely not.")
    default:
      nil
    }
  }

  /// Quarantined, unticked: the robot is
  /// out, saved at once, and has
  /// something to say. Help, open on the
  /// page about it, now says otherwise.
  func release() {
    guard page == .dossier else {
      return
    }
    log(Ledger.rescued)
    volume.rescued = true
    for index in panes.indices
    where panes[index].page == .missing {
      panes[index].page = .settled
    }
    open(.quarantine)
    notice = .balloon
  }
}
