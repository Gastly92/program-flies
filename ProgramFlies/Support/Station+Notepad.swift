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
    edits(page)
  }

  /// The same for any page, as Notepad
  /// may be open behind another window.
  func edits(_ page: ScreenID) -> Bool {
    literate && (page == .notes
      || page == volume.icons[0])
  }

  /// Whether Notepad has nothing new to
  /// save.
  var saved: Bool {
    text == volume.words(in: sheet ?? page)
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

  /// A program picked in the taskbar's
  /// menu. One already open stays as it
  /// is, with whatever is typed in it.
  /// Notepad on a file starts a new one.
  func launch(_ target: ScreenID)
    -> () -> Void {
    {
      let app = target.app
      let live = self.panes.contains {
        $0.app == app && (app != .notes
          || $0.page == target)
      }
      if live {
        self.focus(app)()
      } else {
        self.open(target)
      }
    }
  }
}
