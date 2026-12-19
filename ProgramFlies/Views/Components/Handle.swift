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

extension Station {
  /// A file's name. Names stay literal.
  /// Only the words around them are
  /// translated.
  func name(_ item: ScreenID) -> Text {
    guard let name = volume.name(of: item)
    else { return Text("File Explorer") }
    return item.sealed
      ? Text("\(name) (read-only)")
      : Text(verbatim: name)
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
}
