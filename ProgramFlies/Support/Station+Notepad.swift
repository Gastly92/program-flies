import SwiftUI

/// Notepad, once it is installed.
extension Station {
  /// Whether Notepad is installed: text
  /// files then open in it.
  var literate: Bool {
    volume.level > 5
  }

  /// Whether Notepad can change the
  /// open file: only its own page. The
  /// rest are read-only, every README
  /// too.
  var editing: Bool {
    edits(page)
  }

  /// The same for any page, as Notepad
  /// may be open behind another window.
  func edits(_ page: ScreenID) -> Bool {
    literate && page == .notes
  }

  /// What is typed in the file in
  /// front.
  var text: String {
    get { texts[page] ?? "" }
    set { texts[page] = newValue }
  }

  /// The same for any file, for its
  /// window's field.
  func typing(_ page: ScreenID)
    -> Binding<String> {
    Binding {
      self.texts[page] ?? ""
    } set: {
      self.texts[page] = $0
    }
  }

  /// Whether Notepad has nothing new to
  /// save.
  var saved: Bool {
    text == volume.written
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
  func launch(_ target: ScreenID)
    -> () -> Void {
    {
      let app = target.app
      let live = self.panes.contains {
        $0.app == app
      }
      if live {
        self.focus(app)()
      } else {
        self.open(target)
      }
    }
  }
}

/// The iPhone's keyboard.
extension Station {
  /// It comes up, or goes away.
  func key(_ shown: Bool)
    -> (Notification) -> Void {
    { _ in self.keyed = shown }
  }
}
