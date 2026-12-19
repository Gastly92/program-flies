import SwiftUI

struct DesktopView: View {
  let station: Station

  var body: some View {
    VStack(
      alignment: .leading, spacing: 26
    ) {
      HStack {
        Text("NIGHT SHIFT  /  01")
          .font(.headline.monospaced())
          .wrapsText()
        Spacer()
        Button(
          action: station.show(.hint)
        ) {
          Text("Hint")
            .frame(minHeight: 44)
            .padding(.horizontal, 12)
            .raised()
        }
      }
      icon("Memo", "Shift note", .note)
      icon("Folder", "Tapes", .tapes)
      icon("Console", "Terminal", .terminal)
    }
    .foregroundStyle(.white)
  }

  private func icon(
    _ image: String,
    _ name: LocalizedStringKey,
    _ page: ScreenID
  ) -> some View {
    Button(action: station.show(page)) {
      VStack(spacing: 6) {
        Image(decorative: image)
          .resizable()
          .interpolation(.none)
          .frame(width: 56, height: 56)
          .accessibilityHidden(true)
        Text(name)
          .font(.subheadline.monospaced())
          .wrapsText()
          .padding(4)
          .background(Chrome.ink)
      }
      .frame(minWidth: 104)
      .contentShape(Rectangle())
    }
    .testID(page.rawValue)
  }
}
