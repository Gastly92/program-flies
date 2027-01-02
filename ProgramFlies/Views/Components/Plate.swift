import SwiftUI

/// One card-shaped place in Solitaire, as
/// wide as its column: a card face up or
/// face down, or an empty place with a
/// sign in it.
struct Plate: View {
  enum Look {
    case face(Card), back, empty(String)
  }

  let look: Look
  /// Picked: a thick edge, not only
  /// another color.
  var lit = false

  var body: some View {
    Color.clear
      .aspectRatio(0.7, contentMode: .fit)
      .overlay(alignment: .top) {
        corner
          .font(
            .footnote.bold().monospaced()
          )
          .lineLimit(1)
          .minimumScaleFactor(0.3)
          .padding(2)
      }
      .background(fill)
      .overlay {
        Rectangle().strokeBorder(
          lit ? Chrome.glow : Chrome.ink,
          lineWidth: lit ? 4 : 1
        )
      }
  }

  /// A card's rank and suit, at its top
  /// so it shows under the next card. An
  /// empty place shows what belongs
  /// there.
  @ViewBuilder
  private var corner: some View {
    switch look {
    case .face(let card):
      Text(verbatim: card.mark + card.sign)
        .foregroundStyle(
          card.red
            ? Chrome.alarm : Chrome.ink
        )
    case .back:
      EmptyView()
    case .empty(let sign):
      Text(verbatim: sign)
        .foregroundStyle(Chrome.ink)
    }
  }

  private var fill: Color {
    switch look {
    case .face:
      .white
    case .back:
      Chrome.title
    case .empty:
      Chrome.shade
    }
  }
}
