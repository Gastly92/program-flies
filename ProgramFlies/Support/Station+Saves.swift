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
  /// animation. The antivirus brings
  /// trouble, not a level.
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
    case .wired:
      key = Ledger.robot
      next = .gale
    case .dosed:
      infect()
      return
    default:
      return
    }
    ledger.keep(true, key)
    // The next level has its own README.
    ledger.drop(Ledger.text)
    volume.readme = nil
    volume.level += 1
    open(next)
  }

  /// Restore, in the Recycle Bin: what
  /// was thrown away goes back where it
  /// was.
  func restore() {
    guard page == .trash else {
      return
    }
    if volume.binned {
      ledger.keep(true, Ledger.restored)
      volume.restored = true
    }
    open(.trash)
  }

  /// 005 begins with windows left open:
  /// File Explorer, the Recycle Bin,
  /// minimized, and a game of Fly Sweeper
  /// under way. A relaunch finds them
  /// open again.
  func strew() {
    guard volume.outdated, panes.isEmpty
    else {
      return
    }
    let flies = sweeper.board.flies
    let safe = (0..<36).first {
      !flies.contains($0)
    }
    sweeper.tool = .look
    safe.map { sweeper.tap($0) }
    let step = CGSize(width: -10, height: 44)
    seat(.root, at: .zero)
    seat(.trash, at: step)
    panes[1].folded = true
    seat(.game, at: step)
    sync()
  }

  /// Restart, in the taskbar's menu: the
  /// update installs Notepad, once every
  /// window is closed, minimized ones
  /// too. Saved before the screen goes
  /// dark.
  func update() {
    guard volume.outdated else {
      return
    }
    let busy = panes.contains {
      $0.app != .menu
    }
    guard !busy else {
      if !page.modal {
        origin = page
      }
      open(.hectic)
      return
    }
    ledger.keep(true, Ledger.update)
    volume.level += 1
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
