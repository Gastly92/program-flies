import SwiftUI
import UIKit

struct Wallpaper: View {
  let level: Int
  /// 009's fog, over what it hides.
  let fog: Bool
  /// Whether 010's stars hold still, for
  /// pictures. They do with Reduce Motion
  /// too.
  let still: Bool
  @Environment(\.accessibilityReduceMotion)
  private var reduced

  init(level: Int, fog: Bool, still: Bool) {
    self.level = level
    self.fog = fog
    self.still = still
  }

  var body: some View {
    picture(Self.scene(level), sky)
      .overlay {
        if level == 9 {
          picture("Fog", Self.haze)
            .opacity(fog ? 1 : 0)
            .animation(lift, value: fog)
        } else if level == 10 {
          stars
        }
      }
      .accessibilityHidden(true)
  }

  /// The stars in 010's window, in two
  /// lots that take turns.
  private var stars: some View {
    let calm = still || reduced
    return TimelineView(
      .animation(
        minimumInterval: 0.2, paused: calm
      )
    ) { tick in
      sparkle(
        calm ? .distantPast : tick.date
      )
    }
  }

  private func sparkle(
    _ now: Date
  ) -> some View {
    ZStack {
      picture("Twinkle", .clear)
        .opacity(Station.shine(0, now))
      picture("Glint", .clear)
        .opacity(Station.shine(1, now))
    }
  }

  /// The fog takes its time to go.
  private var lift: Animation? {
    reduced ? nil : .easeInOut(duration: 4)
  }

  /// The scene as one flat image, for the
  /// flies to cut up: the drawing itself
  /// is slow to draw many times. No fog
  /// and no stars.
  func flat(_ size: CGSize) -> UIImage {
    let form =
      UIGraphicsImageRendererFormat()
    form.opaque = true
    form.preferredRange = .standard
    let whole = CGRect(
      origin: .zero, size: size
    )
    return UIGraphicsImageRenderer(
      size: size, format: form
    ).image { page in
      UIColor(sky).setFill()
      page.fill(whole)
      page.cgContext
        .interpolationQuality = .none
      let art = UIImage(
        named: Self.scene(level)
      )
      let own = art?.size ?? size
      let zoom = min(
        size.width / own.width,
        size.height / own.height
      )
      let wide = own.width * zoom
      let high = own.height * zoom
      art?.draw(
        in: CGRect(
          x: (size.width - wide) / 2,
          y: size.height - high,
          width: wide,
          height: high
        )
      )
    }
  }

  private static let haze = Color(
    red: 0.561, green: 0.596, blue: 0.624
  )

  private func picture(
    _ name: String, _ sky: Color
  ) -> some View {
    Image(decorative: name)
      .resizable()
      .interpolation(.none)
      .scaledToFit()
      .frame(
        maxWidth: .infinity,
        maxHeight: .infinity,
        alignment: .bottom
      )
      .background(sky)
  }

  /// The name of a level's picture.
  static func scene(_ level: Int)
    -> String {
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
    case 8:
      "Rain"
    case 9:
      "Clearing"
    case 10:
      "Cake"
    default:
      "Morning"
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
    case 8:
      Color(
        red: 0.29, green: 0.341, blue: 0.42
      )
    case 9:
      Color(
        red: 0.498, green: 0.624, blue: 0.753
      )
    default:
      // The dining room's wall, on 010
      // and the morning after.
      Color(
        red: 0.612, green: 0.525, blue: 0.447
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
      case 9:
        Text("Level 009")
      case 10:
        Text("Level 010")
      default:
        Text("Level 011")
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

/// The mark beside the badge on a level
/// that is solved, or played again: a
/// sign and a word, in the badge's style.
struct Tag: View {
  let page: ScreenID

  var body: some View {
    let again = page == .replay
    let word: LocalizedStringKey = again
      ? "Replay" : "Solved"
    return HStack(spacing: 6) {
      Image(
        systemName: again
          ? "arrow.clockwise" : "checkmark"
      )
      .accessibilityHidden(true)
      Text(word)
    }
    .textCase(.uppercase)
    .font(.headline.monospaced())
    .foregroundStyle(Chrome.ink)
    .padding(8)
    .background(.white)
    .overlay {
      Rectangle()
        .stroke(Chrome.ink, lineWidth: 1)
    }
  }
}
