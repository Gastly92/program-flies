import SwiftUI

/// What a menu offers for the file or
/// folder it is for: a plain list, under
/// File or after a hold.
struct Choices: View {
  let station: Station

  var body: some View {
    let item = station.item
    let fly = item == .pest
    VStack(spacing: 0) {
      Choice(
        name: "Open",
        action: station.show(item)
      )
      Choice(
        name: "Properties",
        action: station.edit
      )
      Choice(
        name: fly ? "Capture" : "Delete",
        action: station.delete
      )
    }
  }
}

struct Choice: View {
  let name: LocalizedStringKey
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Text(name)
        .padding(.horizontal, 12)
        .frame(minHeight: 44)
        .fullWidth(.leading)
        .contentShape(Rectangle())
    }
  }
}

/// An unseen sheet behind an open menu,
/// far bigger than the screen: a tap
/// beside the menu lands on it and
/// shuts the menu.
struct Scrim: View {
  let station: Station

  var body: some View {
    Button(action: station.dismiss) {
      Color.clear
        .contentShape(Rectangle())
    }
    .frame(width: 4000, height: 4000)
    .accessibilityHidden(true)
  }
}
