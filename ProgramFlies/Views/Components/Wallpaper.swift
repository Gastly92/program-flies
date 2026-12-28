import SwiftUI

struct Wallpaper: View {
  let level: Int

  var body: some View {
    Image(decorative: scene)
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

  private var scene: String {
    switch level {
    case 1:
      "Meadow"
    case 2:
      "Dusk"
    case 3:
      "Night"
    case 4:
      "Dawn"
    case 5:
      "Snow"
    case 6:
      "Autumn"
    case 7:
      "Spring"
    default:
      "Rain"
    }
  }

  private var sky: Color {
    switch level {
    case 1:
      Color(
        red: 0.094, green: 0.333, blue: 0.682
      )
    case 2:
      Color(
        red: 0.129, green: 0.125, blue: 0.337
      )
    case 3:
      Color(
        red: 0.055, green: 0.075, blue: 0.176
      )
    case 4:
      Color(
        red: 0.361, green: 0.447, blue: 0.686
      )
    case 5:
      Color(
        red: 0.435, green: 0.498, blue: 0.624
      )
    case 6:
      Color(
        red: 0.122, green: 0.435, blue: 0.471
      )
    case 7:
      Color(
        red: 0.478, green: 0.435, blue: 0.722
      )
    default:
      Color(
        red: 0.29, green: 0.341, blue: 0.42
      )
    }
  }
}

struct LevelBadge: View {
  let level: Int

  var body: some View {
    Group {
      switch level {
      case 1:
        Text("Level 001")
      case 2:
        Text("Level 002")
      case 3:
        Text("Level 003")
      case 4:
        Text("Level 004")
      case 5:
        Text("Level 005")
      case 6:
        Text("Level 006")
      case 7:
        Text("Level 007")
      case 8:
        Text("Level 008")
      default:
        Text("Level 009")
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
