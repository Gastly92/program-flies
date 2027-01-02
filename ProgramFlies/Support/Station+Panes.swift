import SwiftUI

/// The open windows: one a program and
/// one a file, in front of each other,
/// each with a button on the taskbar.
extension Station {
  /// How many taskbar buttons show at a
  /// time. An arrow shifts to the rest.
  static let span = 3

  /// The window in front: the last that
  /// is not minimized.
  private var top: Pane? {
    panes.last { !$0.folded }
  }

  /// The program whose window is in
  /// front.
  var front: ScreenID? {
    top?.app
  }

  /// The windows that show, back to
  /// front.
  var sheets: [Pane] {
    panes.filter { !$0.folded }
  }

  /// The programs with a window, in the
  /// order they opened. Dialogs have no
  /// button.
  var tabs: [ScreenID] {
    panes
      .filter { $0.app != .menu }
      .sorted { $0.born < $1.born }
      .map(\.app)
  }

  /// The set of buttons showing: the one
  /// asked for, or the last there is,
  /// and never before the first.
  var leaf: Int {
    let last = max(0, tabs.count - 1)
      / Self.span
    return max(0, min(shelf, last))
  }

  /// The buttons of that set.
  var shown: [ScreenID] {
    Array(
      tabs
        .dropFirst(leaf * Self.span)
        .prefix(Self.span)
    )
  }

  /// Whether more buttons follow.
  var more: Bool {
    tabs.count > (leaf + 1) * Self.span
  }

  /// The arrows at the ends of the
  /// taskbar's buttons.
  func turn(_ way: Int) -> () -> Void {
    { self.shelf = max(0, self.leaf + way) }
  }

  /// Shows `next`: in its program's
  /// window, brought to the front, or in
  /// a new one, a step down from the
  /// last. A dialog goes as soon as
  /// anything else shows, and so does a
  /// window whose file is gone. A level
  /// change clears the desktop.
  func place(_ next: ScreenID) {
    prune()
    let app = next.app
    if app == .desktop {
      if next != volume.home {
        panes = []
      }
      scene = next
    } else if let index = panes.firstIndex(
      where: { $0.app == app }
    ) {
      var pane = panes.remove(at: index)
      pane.page = next
      pane.folded = false
      panes.append(pane)
    } else {
      let count = CGFloat(
        panes.count { !$0.page.popup }
      )
      seat(
        next,
        at: CGSize(
          width: -10 * count,
          height: 44 * count
        )
      )
    }
    sync()
  }

  /// Shuts dialogs, and windows whose
  /// page is gone from the disk.
  func prune() {
    panes.removeAll {
      $0.app == .menu
        || !volume.contains($0.page)
    }
  }

  /// A new window, in front.
  func seat(
    _ page: ScreenID, at spot: CGSize
  ) {
    born += 1
    panes.append(
      Pane(
        app: page.app,
        page: page,
        slot: Slot(at: spot, in: room),
        born: born
      )
    )
  }

  /// The front window's page is the one
  /// the game is on. Notepad forgets
  /// what was typed in a window that
  /// is gone.
  func sync() {
    page = top?.page ?? scene
    texts = texts.filter { text in
      panes.contains { $0.page == text.key }
    }
  }

  /// A tap on a window behind brings it
  /// forward. So does Restore, for one
  /// that is minimized.
  func focus(_ app: ScreenID)
    -> () -> Void {
    {
      self.offered = nil
      self.started = false
      self.panes.removeAll {
        $0.app == .menu && app != .menu
      }
      guard let index = self.panes
        .firstIndex(where: { $0.app == app })
      else {
        return
      }
      var pane = self.panes.remove(at: index)
      pane.folded = false
      self.panes.append(pane)
      self.sync()
    }
  }

  /// A tap on a taskbar button offers
  /// what can be done with its window.
  /// Another tap takes the offer back.
  func offer(_ app: ScreenID)
    -> () -> Void {
    {
      self.started = false
      self.offered = self.offered == app
        ? nil : app
    }
  }

  /// Minimize: the window goes, its
  /// taskbar button stays. A dialog over
  /// it goes too.
  func fold(_ app: ScreenID?)
    -> () -> Void {
    {
      self.offered = nil
      self.panes.removeAll {
        $0.app == .menu
      }
      guard let index = self.panes
        .firstIndex(where: { $0.app == app })
      else {
        return
      }
      self.panes[index].folded = true
      self.sync()
    }
  }

  /// Minimize, on a window's title bar.
  func stow() {
    fold(front)()
  }

  /// Whether a program's window is
  /// minimized.
  func folded(_ app: ScreenID) -> Bool {
    panes.contains {
      $0.app == app && $0.folded
    }
  }

  /// What the taskbar offers first for a
  /// window that is not in front: none
  /// for the one that is.
  func lift(_ app: ScreenID) -> String? {
    if folded(app) {
      return String(localized: "Restore")
    }
    return app == front
      ? nil
      : String(localized: "Bring forward")
  }

  /// Close, in a window's own way out.
  func quit(_ app: ScreenID)
    -> () -> Void {
    { self.leave(app) }
  }

  /// Close, from the taskbar: as the
  /// window's own Close would. A pop-up
  /// with a way out of its own only
  /// comes forward, and one asks first.
  func shut(_ app: ScreenID)
    -> () -> Void {
    {
      let page = self.panes
        .first { $0.app == app }?.page
      switch page {
      case .doubt:
        self.focus(app)()
        self.open(.surely)
      case .surely, .maze, .fine:
        self.focus(app)()
      default:
        self.leave(app)
      }
    }
  }

  /// Closes a program's window, and any
  /// dialog with it: one left open would
  /// lead back to a window that is gone.
  /// A completed installer saves instead.
  /// The last pop-up to go ends 007.
  func leave(_ app: ScreenID) {
    if panes.contains(where: {
      $0.app == app && $0.page.installed
    }) {
      focus(app)()
      finish()
      return
    }
    offered = nil
    started = false
    panes.removeAll {
      $0.app == app || $0.app == .menu
    }
    sync()
    relieve()
  }

  /// A program's name, for its taskbar
  /// button.
  func label(_ app: ScreenID) -> String {
    switch app {
    case .root:
      String(localized: "File Explorer")
    case .trash:
      String(localized: "Recycle Bin")
    case .game:
      String(localized: "Fly Sweeper")
    case .robot:
      String(localized: "Robot")
    case .setup:
      String(localized: "Setup")
    case .mage:
      String(localized: "Clock Wizard")
    case .paint:
      String(localized: "Paint")
    case .cards:
      String(localized: "Solitaire")
    case .terminal:
      String(localized: "Terminal")
    case .help:
      String(localized: "Help")
    case _ where app.popup:
      String(
        localized: "TotallySafe Antivirus"
      )
    case .notes where volume.notes == nil:
      String(localized: "Notepad")
    default:
      volume.name(of: app) ?? ""
    }
  }
}

/// Where the windows sit.
extension Station {
  /// How far `pane` is from where windows
  /// start. The flies lift theirs away.
  func place(_ pane: Pane) -> CGSize {
    var spot = pane.slot.place
    if pane.page.carried {
      let lift = CGFloat(frozen ? 1 : step)
      spot.width += 3 * lift
      spot.height -= 26 * lift
    }
    return spot
  }

  func fit(_ size: CGSize) {
    room = size
    for index in panes.indices {
      panes[index].slot.fit(size)
    }
  }

  /// A window reports its size.
  func frame(_ app: ScreenID)
    -> (CGSize) -> Void {
    { size in
      self.adjust(app) { $0.frame(size) }
    }
  }

  /// A drag handler that moves the front
  /// window with the finger.
  func drag<Pull>(
    _ pull: KeyPath<Pull, CGSize>
  ) -> (Pull) -> Void {
    { drag in
      self.adjust(self.front) {
        $0.move(by: drag[keyPath: pull])
      }
    }
  }

  func drop<Pull>() -> (Pull) -> Void {
    { _ in
      self.adjust(self.front) { $0.drop() }
    }
  }

  private func adjust(
    _ app: ScreenID?,
    _ change: (inout Slot) -> Void
  ) {
    guard let index = panes.firstIndex(
      where: { $0.app == app }
    ) else {
      return
    }
    change(&panes[index].slot)
  }
}
