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
        .frame(minWidth: 26, minHeight: 44)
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
