import Combine
import SwiftUI

@MainActor
final class Station: ObservableObject {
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
  private let ledger: Ledger
  /// Previews and tests hold still.
  let frozen: Bool
  private var anchor = CGSize.zero
  private var room = CGSize.zero
  private var pane = CGSize.zero

  init(store: UserDefaults) {
    ledger = Ledger(store: store)
    frozen = false
    let disk = Ledger.load(store)
    volume = disk
    page = disk.home
  }

  init(
    preview: ScreenID, frozen: Bool = true
  ) {
    ledger = Ledger(store: nil)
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
    case .drive:
      page = .rename
      item = .drive
    case .confirm:
      page = .confirm
      item = .junk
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

  /// Delete, on a file's own toolbar.
  func discard(_ target: ScreenID)
    -> () -> Void {
    {
      self.pick(target)
      self.delete()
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

  /// Whether Properties calls it
  /// read-only. The disk and the flies'
  /// file keep their names but are not.
  var shut: Bool {
    locked && item != .drive
      && item != .junk
  }

  /// Delete is refused, except that the
  /// flies' file asks first. On the fly
  /// it is Capture: the fly leaves the
  /// desktop for the jar, once.
  func delete() {
    if item == .junk {
      open(.confirm)
      return
    }
    guard item == .pest, volume.infested
    else {
      open(.denied)
      return
    }
    ledger.keep(true, Ledger.jar)
    volume.jarred = true
    open(origin)
  }

  /// Delete, once confirmed: the flies'
  /// file goes for good, as no Recycle
  /// Bin is there to catch it.
  func purge() {
    guard page == .confirm else {
      return
    }
    ledger.keep(volume.level, Ledger.junk)
    volume.cleared = volume.level
    open(.root)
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
      ledger.keep(name, Ledger.pest)
      volume.fly = name
    } else {
      ledger.keep(name, Ledger.label)
      volume.folder = name
    }
    open(origin)
  }

  func finish() {
    let key: String
    let next: ScreenID
    switch page {
    case .ready:
      key = Ledger.receipt
      next = .swarm
    case .fitted:
      key = Ledger.taskbar
      next = .scatter
    case .binned:
      key = Ledger.bin
      next = .sweep
    default:
      return
    }
    ledger.keep(true, key)
    volume.level += 1
    settle()
    open(next)
  }

  /// The time the taskbar's clock shows.
  func time(_ now: Date) -> Date {
    ledger.store == nil ? Self.eve : now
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
