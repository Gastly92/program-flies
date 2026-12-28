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
      item = .archive
      origin = .history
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
  /// pop-ups and Paint.
  private func play(_ preview: ScreenID) {
    switch preview {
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
    default:
      break
    }
  }
}
