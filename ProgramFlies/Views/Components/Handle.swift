import SwiftUI

/// A file, folder or program the player
/// can open or long-press for its menu.
/// VoiceOver gets both as actions.
struct Handle<Content: View>: View {
  let item: ScreenID
  let station: Station
  @ViewBuilder
  let content: Content

  var body: some View {
    let open = station.show(item)
    let menu = station.menu(item)
    content
      .contentShape(Rectangle())
      .onTapGesture(
        count: item.taps, perform: open
      )
      .onLongPressGesture(perform: menu)
      .accessibilityElement(
        children: .combine
      )
      .accessibilityAddTraits(.isButton)
      .accessibilityAction(.default, open)
      .accessibilityAction(
        named: Text("Menu"), menu
      )
      .testID(item.rawValue)
  }
}

/// A file's name. The folder the player
/// renames is never translated.
struct Name: View {
  let item: ScreenID
  let station: Station

  var body: some View {
    if let name = station.volume.label(
      item
    ) {
      Text(verbatim: name)
    } else {
      Text(item.filename)
    }
  }
}

extension ScreenID {
  var symbol: String {
    switch self {
    case .note, .memo, .closing, .original,
      .copy, .picture, .dusk, .solution,
      .outcome:
      "Memo"
    case .setup, .package, .upgrade,
      .relic:
      "Setup"
    default:
      "Folder"
    }
  }

  var filename: LocalizedStringKey {
    switch self {
    case .history, .shelf:
      "History"
    case .archive:
      "001 (read-only)"
    case .annals:
      "002 (read-only)"
    case .note, .memo, .closing, .original,
      .copy:
      "README.TXT"
    case .picture, .dusk:
      "WALLPAPER.BMP"
    case .setup, .package:
      "SETUP.EXE"
    case .upgrade, .relic:
      "TASKBAR.EXE"
    case .solution, .outcome:
      "SOLUTION.TXT"
    default:
      "File Explorer"
    }
  }
}
