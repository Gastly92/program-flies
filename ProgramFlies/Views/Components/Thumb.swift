import SwiftUI

/// A level's place in the list: a small
/// picture of it over its number. A
/// solved one has a check, one out of
/// reach a lock. A level not yet reached
/// is an empty place.
struct Thumb: View {
  enum Kind {
    case unseen, open, solved, locked

    /// What VoiceOver adds to the level.
    var name: Text {
      switch self {
      case .solved:
        Text("Solved")
      case .locked:
        Text("Locked")
      default:
        Text(verbatim: "")
      }
    }

    /// The sign in the picture's corner.
    var sign: String? {
      switch self {
      case .solved:
        "checkmark"
      case .locked:
        "lock.fill"
      default:
        nil
      }
    }
  }

  let level: Int
  let state: Kind
  /// Whether it is the level showing.
  var here = false

  var body: some View {
    let reached = state != .unseen
    let plain: Color = reached
      ? .white : .clear
    return VStack(spacing: 2) {
      frame
      Text(verbatim: mark)
        .lineLimit(1)
        .minimumScaleFactor(0.5)
        .foregroundStyle(
          here ? .white : Chrome.ink
        )
        .opacity(reached ? 1 : 0)
    }
    .padding(4)
    .fullWidth()
    .background(here ? Chrome.title : plain)
    .border(Chrome.ink)
    .opacity(reached ? 1 : 0.25)
    // The picture is taller than what
    // shows of it, and clipping it does
    // not stop it from taking taps.
    .contentShape(
      [.interaction, .accessibility],
      Rectangle()
    )
  }

  private var mark: String {
    Station.digits(level)
  }

  private var frame: some View {
    Chrome.shade
      .frame(height: 62)
      .overlay(alignment: .bottom) {
        if state != .unseen {
          picture
            .opacity(
              state == .locked ? 0.35 : 1
            )
        }
      }
      .clipped()
      .overlay(alignment: .topTrailing) {
        if let sign = state.sign {
          Image(systemName: sign)
            .font(.caption.bold())
            .foregroundStyle(Chrome.ink)
            .padding(3)
            .background(.white)
            .border(Chrome.ink)
            .accessibilityHidden(true)
        }
      }
  }

  /// The part with the windmills, and on
  /// 010 the cake.
  private var picture: some View {
    Image(
      decorative: Wallpaper.scene(level)
    )
    .resizable()
    .interpolation(.medium)
    .aspectRatio(0.6, contentMode: .fill)
    .offset(y: 20)
  }
}
