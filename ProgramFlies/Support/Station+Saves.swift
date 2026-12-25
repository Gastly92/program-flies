import Foundation

/// What a tap changes on the disk, saved
/// at once: installers, the Recycle Bin,
/// the update and Notepad.
extension Station {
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

  /// Finish, on an installer's last page:
  /// the next level, saved before the
  /// animation.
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
    case .stored:
      key = Ledger.saver
      next = .gale
    default:
      return
    }
    ledger.keep(true, key)
    // The next level has its own README.
    ledger.drop(Ledger.text)
    volume.readme = nil
    volume.level += 1
    slot.settle()
    open(next)
  }

  /// Restore, in the Recycle Bin: what
  /// was thrown away goes back where it
  /// was.
  func restore() {
    guard page == .trash else {
      return
    }
    if volume.stuffed {
      ledger.drop(Ledger.tossed)
      volume.tossed = false
    } else if volume.binned {
      ledger.keep(true, Ledger.restored)
      volume.restored = true
    }
    open(.trash)
  }

  /// Delete, with a Recycle Bin to catch
  /// the flies' file: it only moves, and
  /// still fills the disk.
  func toss() {
    ledger.keep(true, Ledger.tossed)
    volume.tossed = true
    open(.root)
  }

  /// Empty, once confirmed: the flies'
  /// file goes for good.
  func dump() {
    guard page == .dump else {
      return
    }
    ledger.keep(true, Ledger.dumped)
    volume.dumped = true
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
    if page == .notes {
      ledger.keep(words, Ledger.notes)
      volume.notes = words
    } else {
      ledger.keep(words, Ledger.text)
      volume.readme = words
    }
    text = words
  }
}
