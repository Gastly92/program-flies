import SwiftUI

/// One of a few buttons that swap: the
/// one in use is dark and underlined.
struct Switch: View {
  let name: LocalizedStringKey
  let live: Bool
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      Text(name)
        .underline(live)
        .padding(.horizontal, 9)
        .frame(minHeight: 44)
        .foregroundStyle(
          live ? .white : Chrome.ink
        )
        .background(
          live ? Chrome.title : Chrome.plate
        )
        .border(Chrome.ink, width: 2)
    }
    .accessibilityAddTraits(
      live ? .isSelected : []
    )
  }
}

/// A box to tick, with its name beside it.
struct Box: View {
  let name: LocalizedStringKey
  let ticked: Bool
  let action: () -> Void

  var body: some View {
    Button(action: action) {
      HStack {
        // As big as the box at any text
        // size.
        Image(systemName: "xmark")
          .resizable()
          .bold()
          .padding(8)
          .opacity(ticked ? 1 : 0)
          .frame(width: 28, height: 28)
          .background(.white)
          .border(Chrome.ink, width: 2)
          .accessibilityHidden(true)
        Text(name)
      }
      .frame(minHeight: 44)
      .fullWidth(.leading)
      .contentShape(Rectangle())
    }
    .accessibilityLabel(Text(name))
    .accessibilityValue(
      ticked
        ? Text("Ticked")
        : Text("Not ticked")
    )
  }
}
