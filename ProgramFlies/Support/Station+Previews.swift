/// How previews and snapshots open on a
/// screen state.
extension Station {
  func stage(_ preview: ScreenID) {
    switch preview {
    case .start:
      page = .third
    case .pest:
      page = .second
      held = .pest
    case .facts:
      page = .rename
      item = .explorerDir
      origin = .programs
    case .drive:
      page = .rename
      item = .drive
    case .gnat:
      page = .rename
      item = .gnat
      origin = .jar
      draft = Volume.gnat
    case .confirm:
      item = .junk
    case .emptied:
      page = .trash
    case .fifth:
      strew()
    case .stow:
      page = .fifth
      strew()
      offered = .trash
    case .tools:
      page = .fifth
    case .suite:
      page = .sixth
    case .studio:
      page = .ninth
    case .blank:
      page = .notes
    default:
      if preview.installedFile {
        page = volume.route(preview)
      }
      play(preview)
    }
    if panes.isEmpty {
      place(page)
    }
  }

  /// The same, for Fly Sweeper, the
  /// pop-ups, Paint, C:\TEMP with the
  /// setup back in it, the robot's
  /// Properties, the screen saver, and
  /// the list of levels with two pages.
  private func play(_ preview: ScreenID) {
    switch preview {
    case .retort:
      page = .dossier
      item = .robotExe
      poked = 2
    case .parole:
      page = .dossier
      item = .robotExe
      pardoned = true
    case .gallery, .annex:
      page = .levels
      album = preview == .annex ? 1 : 0
    case .roster:
      page = .tenth
    case .saver:
      page = .tenth
      asleep = true
    case .cleared:
      page = .game
      sweeper.finish()
    case .crowded:
      page = .game
      sweeper.crowd()
    case .stung:
      page = .game
      sweeper.slip()
    case .outbreak:
      scatter(Volume.popups)
    case .pile:
      relapse()
      shelf = 1
    case .offer:
      page = .stuck
      offered = .stuck
    case .doodle:
      page = .paint
      sketch.doodle()
    case .found:
      page = .temp
    default:
      tour(preview)
    }
  }

  /// The same, for a solved level that
  /// is visited, and one played again:
  /// its mark's offer, the list of levels
  /// then, and a later level asked for.
  private func tour(_ preview: ScreenID) {
    switch preview {
    case .solved:
      roam(to: 1)
    case .revisit:
      page = .levels
      shift(to: 1)
    case .replay:
      shift(to: 1)
    case .depart:
      shift(to: 1)
      bound = 2
    default:
      gala(preview)
      return
    }
    scene = volume.home
  }

  /// The same, for 010's present, the
  /// menu's group of games, Solitaire and
  /// the fly of its first win.
  private func gala(_ preview: ScreenID) {
    switch preview {
    case .present:
      page = .desktop
    case .lineup:
      page = .eleventh
    case .games:
      page = .eleventh
      grouped = true
    case .chosen:
      page = .cards
      cards.tap(.stock)
      cards.tap(.waste)
    case .triumph:
      page = .cards
      cards.finish()
    case .moth:
      page = .rename
      item = .moth
      origin = .jar
      draft = Volume.moth
    default:
      break
    }
  }
}
