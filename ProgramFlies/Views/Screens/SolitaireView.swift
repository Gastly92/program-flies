import SwiftUI

/// Solitaire: the stock and what was
/// drawn from it, a home for each suit,
/// and seven piles. A tap picks a place,
/// and the next says where its cards go.
/// Nothing is dragged or held.
struct SolitaireView: View {
  /// Observed: playing changes no page.
  @ObservedObject var station: Station
  /// How much of a card shows under the
  /// next one. It grows with the text.
  @ScaledMetric private var strip: CGFloat

  init(station: Station) {
    self.station = station
    _strip = ScaledMetric(
      wrappedValue: 19, relativeTo: .footnote
    )
  }

  var body: some View {
    Panel(
      title: Text("Solitaire"),
      station: station
    ) {
      VStack(spacing: 8) {
        top
        HStack(alignment: .top, spacing: 3) {
          ForEach(0..<7, id: \.self) {
            pile($0)
          }
        }
      }
      Text(station.cards.report)
        .testID("report")
      Key(
        name: "New Game",
        action: station.shuffle
      )
    }
  }

  /// The stock, the card drawn last, a
  /// gap, and the four homes: seven
  /// places, in line with the piles.
  private var top: some View {
    let game = station.cards
    let drawn = game.shown(.waste).last
    return HStack(spacing: 3) {
      place(.stock, "stock") {
        Plate(
          look: game.stock.isEmpty
            ? .empty("↻") : .back
        )
      }
      place(.waste, "waste") {
        Plate(
          look: drawn.map(Plate.Look.face)
            ?? .empty(""),
          lit: game.picked == .waste
        )
      }
      Plate(look: .back)
        .hidden()
      ForEach(0..<4, id: \.self) {
        home($0)
      }
    }
  }

  /// A place to tap, named for VoiceOver.
  private func place(
    _ spot: Solitaire.Spot,
    _ name: String,
    @ViewBuilder cards: () -> some View
  ) -> some View {
    let game = station.cards
    return Button(
      action: station.play(spot)
    ) {
      cards()
        .contentShape(Rectangle())
    }
    .accessibilityLabel(game.label(spot))
    .accessibilityAddTraits(
      game.picked == spot ? .isSelected : []
    )
    .testID(name)
  }

  /// A suit's home: its top card, or its
  /// sign while it is empty.
  private func home(
    _ suit: Int
  ) -> some View {
    let game = station.cards
    let count = game.home[suit]
    let card = Card(
      id: suit * 13 + count - 1
    )
    return Button(
      action: station.play(.home)
    ) {
      Plate(
        look: count > 0
          ? .face(card)
          : .empty(Card.signs[suit])
      )
    }
    .accessibilityLabel(game.shelf(suit))
    .testID("home-\(suit)")
  }

  /// How far down a pile its card `nth`
  /// starts, with `hidden` face down
  /// under it.
  private func drop(
    _ nth: Int, under hidden: Int
  ) -> CGFloat {
    let slivers = CGFloat(min(nth, hidden))
    let strips = CGFloat(
      max(0, nth - hidden)
    )
    return slivers * 7 + strips * strip
  }

  /// A pile, fanned down: a sliver of
  /// each card face down, and a strip of
  /// each that shows.
  private func pile(
    _ index: Int
  ) -> some View {
    let game = station.cards
    let cards = game.piles[index]
    let hidden = game.hidden[index]
    let lit = game.picked == .pile(index)
    return place(
      .pile(index), "pile-\(index)"
    ) {
      ZStack(alignment: .top) {
        Plate(look: .empty(""))
        ForEach(
          cards.indices, id: \.self
        ) { nth in
          Plate(
            look: nth < hidden
              ? .back : .face(cards[nth]),
            lit: lit
              && nth + 1 == cards.count
          )
          .padding(
            .top, drop(nth, under: hidden)
          )
        }
      }
    }
  }
}
