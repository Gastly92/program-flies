import Foundation

/// What a tap changes on the disk, saved
/// at once: installers, the Recycle Bin,
/// the update and Notepad. The clock is
/// in `Station+Clock.swift`.
extension Station {
  /// Delete, once confirmed: the flies'
  /// file goes for good, as no Recycle
  /// Bin is there to catch it.
  func purge() {
    guard page == .confirm else {
      return
    }
    log(Ledger.junk)
    volume.cleared = true
    open(.temp)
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
    case .primed:
      key = Ledger.paint
      next = .drift
    case .dozed:
      key = Ledger.saver
      next = .lull
    case .dealt:
      key = Ledger.cards
      next = .party
    case .dosed:
      infect()
      return
    default:
      return
    }
    climb(key)
    open(next)
  }

  /// Restore, in the Recycle Bin: what
  /// was thrown away goes back to
  /// C:\TEMP, where it was.
  func restore() {
    guard page == .trash else {
      return
    }
    if volume.binned {
      log(Ledger.restored)
      volume.restored = true
    }
    open(.trash)
  }

  /// 005 begins with windows left open:
  /// File Explorer and the Recycle Bin,
  /// minimized. Fly Sweeper stays shut:
  /// a game under way read as the thing
  /// to solve. A relaunch finds them
  /// open again.
  func strew() {
    guard volume.outdated, panes.isEmpty
    else {
      return
    }
    let step = CGSize(width: -10, height: 44)
    seat(.root, at: .zero)
    seat(.trash, at: step)
    panes[1].folded = true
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
      open(.hectic)
      return
    }
    climb(Ledger.update)
    open(.halting)
  }

  /// Save, in Notepad: the whole text, or
  /// none of it past a page.
  func save() {
    guard editing, !over else {
      return
    }
    let words = text
    ledger.keep(words, Ledger.notes)
    volume.notes = words
    // `volume` publishes nothing: this
    // redraws the window, Save greyed.
    text = words
  }
}
