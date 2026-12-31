import SwiftUI

/// A level's place in the list: a small
/// picture of it once it is solved, over
/// its number. Until then the picture is
/// a question mark, and a level not yet
/// reached is an empty place.
struct Thumb: View {
  enum Look {
    case solved, open, empty
  }

  let level: Int
  let look: Look
  /// Whether it is the level in play.
  let here: Bool

  var body: some View {
    let plain: Color = look == .empty
      ? .clear : .white
    return VStack(spacing: 2) {
      frame
      Text(verbatim: mark)
        .lineLimit(1)
        .minimumScaleFactor(0.5)
        .foregroundStyle(
          here ? .white : Chrome.ink
        )
        .opacity(look == .empty ? 0 : 1)
    }
    .padding(4)
    .fullWidth()
    .background(here ? Chrome.title : plain)
    .border(Chrome.ink)
    .opacity(look == .empty ? 0.25 : 1)
    // The picture is taller than what
    // shows of it, and clipping it does
    // not stop it from taking taps.
    .contentShape(
      [.interaction, .accessibility],
      Rectangle()
    )
  }

  /// "001", the same in every language.
  private var mark: String {
    String(format: "%03d", level)
  }

  private var frame: some View {
    Chrome.shade
      .frame(height: 62)
      .overlay(alignment: .bottom) {
        if look == .solved {
          picture
        } else if look == .open {
          Text(verbatim: "?")
            .font(.title.monospaced().bold())
            .foregroundStyle(.white)
            .frame(maxHeight: .infinity)
        }
      }
      .clipped()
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
