import Foundation

/// Notepad, once it is installed.
extension Station {
  /// Whether Notepad is installed: text
  /// files then open in it.
  var literate: Bool {
    volume.level > 5
  }

  /// Whether Notepad can change the
  /// open file. Only the README on the
  /// live desktop is not read-only.
  var editing: Bool {
    page == .finale
  }

  /// Whether Notepad has nothing new to
  /// save.
  var saved: Bool {
    text == volume.words
  }

  /// Whether the text is longer than
  /// Notepad saves. Save then waits, so
  /// nothing typed is cut off unseen.
  var over: Bool {
    text.count > Volume.page
  }

  /// Whether Save is greyed out.
  var idle: Bool {
    saved || over
  }

  /// Notepad's text once `next` opens. A
  /// dialog over the README, and going
  /// back from it, keep what is typed.
  /// Anything else drops it.
  func draft(opening next: ScreenID)
    -> String {
    let kept = next.modal
      || page.modal && next == .finale
    return kept ? text : volume.words
  }

  /// A program picked in the taskbar's
  /// menu. One already open stays as it
  /// is, with whatever is typed in it.
  func launch(_ target: ScreenID)
    -> () -> Void {
    {
      if self.page == target {
        self.toggle()
      } else {
        self.open(target)
      }
    }
  }
}
