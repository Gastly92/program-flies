import SwiftUI

struct Wallpaper: View {
  let second: Bool

  var body: some View {
    Image(
      decorative: second ? "Dusk" : "Meadow"
    )
    .resizable()
    .interpolation(.none)
    .scaledToFit()
    .frame(
      maxWidth: .infinity,
      maxHeight: .infinity,
      alignment: .bottom
    )
    .background(sky)
    .accessibilityHidden(true)
  }

  private var sky: Color {
    if second {
      return Color(
        red: 0.129, green: 0.125, blue: 0.337
      )
    }
    return Color(
      red: 0.094, green: 0.333, blue: 0.682
    )
  }
}

struct LevelBadge: View {
  let second: Bool

  var body: some View {
    Group {
      if second {
        Text("Level 002")
      } else {
        Text("Level 001")
      }
    }
    .textCase(.uppercase)
    .font(.headline.monospaced())
    .foregroundStyle(.white)
    .padding(8)
    .background(Chrome.ink)
    .overlay {
      Rectangle()
        .stroke(.white, lineWidth: 1)
    }
    .fullWidth(.trailing)
  }
}
