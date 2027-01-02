/// Properties, Delete and new names.
extension Station {
  /// Properties, from the menu or a
  /// folder's own button. The name there
  /// starts as the one it has.
  func edit() {
    draft = volume.name(of: item) ?? ""
    open(.rename)
  }

  /// Whether Properties shows the name
  /// as fixed. Only the live programs
  /// folder and the flies take new names.
  var locked: Bool {
    ![.programs, .pest, .gnat, .moth]
      .contains(item)
  }

  /// Whether Properties calls it
  /// read-only. The disk and the flies'
  /// file keep their names but are not,
  /// and nor is Notepad's page.
  var shut: Bool {
    locked && item != .drive
      && item != .junk && item != .notes
  }

  /// Delete is refused, except that the
  /// flies' file asks first.
  /// Notepad's page is open in Notepad
  /// whenever it can be asked. On the fly
  /// it is Capture: the fly leaves the
  /// desktop for the jar, once.
  func delete() {
    if item == .junk {
      open(.confirm)
      return
    }
    if item == .notes {
      open(.busy)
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
    } else if item == .gnat {
      ledger.keep(name, Ledger.gnat)
      volume.second = name
    } else if item == .moth {
      ledger.keep(name, Ledger.moth)
      volume.third = name
    } else {
      if parked == nil {
        ledger.keep(name, Ledger.label)
      }
      volume.folder = name
    }
    open(origin)
  }
}
