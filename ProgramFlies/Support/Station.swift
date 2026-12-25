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
  /// Where the open window sits.
  @Published var slot = Slot()
  /// The name being typed in Properties.
  @Published var draft = Volume.original
  /// Closing its window keeps the board,
  /// a relaunch deals another.
  @Published var sweeper: Sweeper
  /// The text being typed in Notepad.
  @Published var text = ""
  private(set) var volume: Volume
  /// The file or folder the menu is for.
  private(set) var item = ScreenID.programs
  /// Where the menu was opened.
  private var origin = ScreenID.root
  private let ledger: Ledger
  /// Previews and tests hold still.
  let frozen: Bool

  init(
    store: UserDefaults,
    seed: UInt64 = .random(in: 0...(.max))
  ) {
    sweeper = Sweeper(seed: seed)
    ledger = Ledger(store: store)
    frozen = false
    let disk = Ledger.load(store)
    volume = disk
    text = disk.words
    page = disk.home
  }

  init(
    preview: ScreenID, frozen: Bool = true
  ) {
    ledger = Ledger(store: nil)
    sweeper = Sweeper(seed: 7)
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
    case .emptied:
      page = .trash
    case .tools:
      page = .fifth
    case .cleared:
      page = .game
      sweeper.finish()
    case .crowded:
      page = .game
      sweeper.trapping = true
      sweeper.tap(1)
      sweeper.tap(7)
    case .suite:
      page = .sixth
    default:
      page = preview
    }
    text = volume.words
    started = preview == .start
      || preview == .tools
      || preview == .suite
    step = 12
  }

  func close() {
    slot.settle()
    open(volume.home)
  }

  /// Opening the fly only shoos it to
  /// the next icon. In the jar it stays
  /// put, and shows its Properties.
  func open(_ target: ScreenID) {
    guard target != .pest else {
      if page == .jar {
        pick(.pest)
        edit()
        return
      }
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
    text = draft(opening: next)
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

  /// A tap on the level's badge asks
  /// whether to start over.
  func ask() {
    if !page.modal {
      origin = page
    }
    open(.reset)
  }

  /// Start over, once confirmed: the
  /// save is wiped and 001 begins again.
  func restart() {
    guard page == .reset else {
      return
    }
    ledger.wipe()
    volume = Volume(level: 1)
    deal()
    perch = 1
    slot.settle()
    open(volume.home)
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
    ledger.keep(true, Ledger.junk)
    volume.cleared = true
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
    case .loaded:
      key = Ledger.sweeper
      next = .flurry
    default:
      return
    }
    ledger.keep(true, key)
    volume.level += 1
    slot.settle()
    open(next)
  }
}

extension Station {
  /// The time the taskbar's clock shows.
  func time(_ now: Date) -> Date {
    ledger.store == nil ? Self.eve : now
  }

  /// ScreenHost cancels this task whenever
  /// the user leaves the current page. The
  /// restart takes its time even with
  /// Reduce Motion: only a bar fills.
  func animate(reduced: Bool) async {
    let start = page
    guard !frozen, let next = start.sequel
    else { return }
    if !reduced || start.dark {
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

/// Restore, the update and Notepad. Here,
/// as only this file may change the save.
extension Station {
  /// Restore, in the Recycle Bin: what
  /// the flies threw away goes back
  /// where it was. Saved at once.
  func restore() {
    guard page == .trash, volume.binned
    else {
      return
    }
    ledger.keep(true, Ledger.restored)
    volume.restored = true
    open(.trash)
  }

  /// Restart, in the taskbar's menu: the
  /// update installs Notepad. Saved
  /// before the screen goes dark.
  func update() {
    guard volume.outdated else {
      return
    }
    ledger.keep(true, Ledger.update)
    volume.level += 1
    slot.settle()
    open(.halting)
  }

  /// Save, in Notepad: the whole text, or
  /// none of it past a page.
  func save() {
    guard editing, !over else {
      return
    }
    let words = text
    ledger.keep(words, Ledger.text)
    volume.readme = words
    text = words
  }
}
