import Foundation

/// Notepad, once it is installed.
extension Station {
  /// Whether Notepad is installed: text
  /// files then open in it.
  var literate: Bool {
    volume.level > 5
  }

  /// Whether Notepad can change the
  /// open file: its own page, and the
  /// README on the live desktop. The
  /// rest are read-only.
  var editing: Bool {
    literate && (page == .notes
      || page == volume.icons[0])
  }

  /// Whether Notepad has nothing new to
  /// save.
  var saved: Bool {
    text == volume.words(in: page)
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
  /// dialog over a page, and going back
  /// from it, keep what is typed there.
  /// Anything else drops it.
  func draft(opening next: ScreenID)
    -> String {
    let kept = next.modal
      || page.modal && next == origin
    return kept
      ? text : volume.words(in: next)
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
