import Combine
import SwiftUI

@MainActor
final class Station: ObservableObject {
  private static let receipt =
    "desktop.explorer.v1"
  private static let taskbar =
    "desktop.taskbar.v1"
  private static let label =
    "desktop.programs.v1"
  private static let pest =
    "desktop.fly.v1"
  private static let jar =
    "desktop.jar.v1"
  /// The last minute of 1999, shown by
  /// the clock in previews and tests.
  private static let eve = Date(
    timeIntervalSince1970: 946_684_740
  )

  @Published private(set) var page: ScreenID
  @Published private(set) var step = 0
  /// Whether the taskbar's menu is open.
  @Published private(set) var started = false
  /// What the player is holding down.
  @Published private(set) var held:
    ScreenID?
  /// Which desktop icon the fly is on.
  @Published private(set) var perch = 1
  /// How far the open window has been
  /// dragged from where windows start.
  @Published private(set) var place =
    CGSize.zero
  /// The name being typed in Properties.
  @Published var draft = Volume.original
  private(set) var volume: Volume
  /// The file or folder the menu is for.
  private(set) var item = ScreenID.programs
  /// Where the menu was opened.
  private var origin = ScreenID.root
  private let store: UserDefaults?
  /// Previews and tests hold still.
  let frozen: Bool
  private var anchor = CGSize.zero
  private var room = CGSize.zero
  private var pane = CGSize.zero

  init(store: UserDefaults) {
    self.store = store
    frozen = false
    var level = 1
    if store.bool(forKey: Self.taskbar) {
      level = 3
    } else if store.bool(
      forKey: Self.receipt
    ) {
      level = 2
    }
    var disk = Volume(
      level: level,
      folder: store.string(
        forKey: Self.label
      ) ?? Volume.original
    )
    disk.keep(
      fly: store.string(forKey: Self.pest),
      jarred: store.bool(forKey: Self.jar)
    )
    // An older save says the fly is gone
    // only by its empty name, which a
    // rename would replace.
    store.set(disk.jarred, forKey: Self.jar)
    volume = disk
    page = disk.home
  }

  init(
    preview: ScreenID, frozen: Bool = true
  ) {
    store = nil
    self.frozen = frozen
    volume = Volume(showing: preview)
    switch preview {
    case .start:
      page = .third
    case .pest:
      page = .second
      held = .pest
    case .facts:
      page = .rename
      item = .archive
      origin = .history
    default:
      page = preview
    }
    started = preview == .start
    step = 12
  }

  func close() {
    settle()
    open(volume.home)
  }

  /// Opening the fly only shoos it to
  /// the next icon.
  func open(_ target: ScreenID) {
    guard target != .pest else {
      perch += 1
      dismiss()
      return
    }
    let next = volume.route(target)
    guard volume.contains(next) else {
      return
    }
    step = 0
    started = false
    page = next
  }

  func show(_ target: ScreenID)
    -> () -> Void {
    { self.open(target) }
  }

  /// Opens the context menu for `target`
  /// and remembers where to return.
  func menu(_ target: ScreenID)
    -> () -> Void {
    {
      self.pick(target)
      self.open(.menu)
    }
  }

  /// Properties, in File Explorer, for
  /// the folder that is open.
  func inspect(_ target: ScreenID)
    -> () -> Void {
    {
      self.pick(target)
      self.edit()
    }
  }

  /// What a menu or Properties is for, and
  /// where it began.
  private func pick(_ target: ScreenID) {
    held = nil
    item = target
    if !page.modal {
      origin = page
    }
  }

  /// A tap beside an open menu shuts it.
  func dismiss() {
    guard page == .menu else {
      return
    }
    back()
  }

  /// Tracks a finger held on `target`,
  /// so its ring can fill.
  func press(_ target: ScreenID)
    -> (Bool) -> Void {
    { self.held = $0 ? target : nil }
  }

  /// Remembers how much room windows
  /// have. When it shrinks, as under
  /// the keyboard, the window moves back
  /// wholly into view.
  func fit(_ size: CGSize) {
    room = size
    move(by: .zero)
    anchor = place
  }

  /// Remembers how big the open window
  /// is, and keeps it wholly in view.
  func frame(_ size: CGSize) {
    pane = size
    move(by: .zero)
    anchor = place
  }

  private func move(by pull: CGSize) {
    place = Desk.clamp(
      anchor,
      plus: pull,
      size: pane,
      in: room
    )
  }

  /// A drag handler that moves the open
  /// window with the finger.
  func drag<Pull>(
    _ pull: KeyPath<Pull, CGSize>
  ) -> (Pull) -> Void {
    { self.move(by: $0[keyPath: pull]) }
  }

  /// The window stays where it is let go.
  func drop<Pull>() -> (Pull) -> Void {
    { _ in self.anchor = self.place }
  }

  /// The next window opens where windows
  /// start.
  private func settle() {
    place = .zero
    anchor = .zero
  }

  /// Leaves a menu or a dialog.
  func back() {
    open(volume.parent(of: page) ?? origin)
  }

  /// Opens or closes the taskbar's menu
  /// over whatever window is showing.
  func toggle() {
    started.toggle()
  }

  /// Properties, from the menu or a
  /// folder's own button. The name there
  /// starts as the one it has.
  func edit() {
    draft = volume.name(of: item) ?? ""
    open(.rename)
  }

  /// Whether Properties shows the name
  /// as fixed. Only the live programs
  /// folder and the fly take new names.
  var locked: Bool {
    item != .programs && item != .pest
  }

  /// Delete, from the menu, is refused.
  /// On the fly it is Capture: the fly
  /// leaves the desktop for the jar,
  /// once.
  func delete() {
    guard item == .pest, volume.infested
    else {
      open(.denied)
      return
    }
    store?.set(true, forKey: Self.jar)
    volume.jarred = true
    open(origin)
  }

  /// OK, in Properties. A new name is
  /// saved at once, so it survives a
  /// relaunch before the installer runs
  /// again.
  func rename() {
    guard page == .rename else {
      return
    }
    let name = Volume.clean(draft)
    guard !locked else {
      open(origin)
      return
    }
    guard !name.isEmpty else {
      return
    }
    if item == .pest {
      store?.set(name, forKey: Self.pest)
      volume.fly = name
    } else {
      store?.set(name, forKey: Self.label)
      volume.folder = name
    }
    open(origin)
  }

  func finish() {
    let key: String
    switch page {
    case .ready:
      key = Self.receipt
    case .fitted:
      key = Self.taskbar
    default:
      return
    }
    store?.set(true, forKey: key)
    volume.level += 1
    settle()
    open(page == .ready ? .swarm : .scatter)
  }

  /// The time the taskbar's clock shows.
  func time(_ now: Date) -> Date {
    store == nil ? Self.eve : now
  }

  /// ScreenHost cancels this task whenever
  /// the user leaves the current page.
  func animate(reduced: Bool) async {
    let start = page
    guard !frozen, let next = start.sequel
    else { return }
    if !reduced {
      for frame in 1...32 {
        try? await Task.sleep(
          for: .milliseconds(40)
        )
        guard !Task.isCancelled,
          page == start
        else { return }
        step = frame
      }
    }
    open(next)
    if next == volume.home {
      AccessibilityNotification
        .Announcement(volume.title).post()
    }
  }
}
