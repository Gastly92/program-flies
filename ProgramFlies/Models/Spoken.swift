import Foundation

/// What VoiceOver says of Solitaire's
/// cards, a place at a time.
extension Solitaire {
  /// The stock, what was drawn or a pile.
  func label(_ spot: Spot) -> String {
    if case .pile(let index) = spot {
      return heap(index)
    }
    if spot == .waste {
      return drawn
    }
    if stock.isEmpty {
      return String(
        localized: "Stock, empty"
      )
    }
    return String(localized: "Stock")
  }

  /// The card drawn last, if there is one.
  private var drawn: String {
    guard let card = shown(.waste).last
    else {
      return String(
        localized: "No card drawn"
      )
    }
    let name = card.name
    return String(
      localized: "Drawn: \(name)"
    )
  }

  /// A pile: how many cards lie face
  /// down, then the ones that show, from
  /// the table up.
  private func heap(_ index: Int) -> String {
    let place = index + 1
    let under = hidden[index]
    let names = shown(.pile(index))
      .map(\.name)
      .formatted(.list(type: .and))
    if piles[index].isEmpty {
      return String(
        localized: "Pile \(place), empty"
      )
    }
    if under == 0 {
      return String(
        localized: "Pile \(place): \(names)"
      )
    }
    return String(localized: """
      Pile \(place): \(under) face down, \
      then \(names)
      """)
  }

  /// A suit's home: how far it has got.
  func shelf(_ suit: Int) -> String {
    let family = Card.family(suit)
    let count = home[suit]
    guard count > 0 else {
      return String(
        localized: "\(family), none home"
      )
    }
    let top = Card.title(count)
    return String(
      localized: "\(family), up to \(top)"
    )
  }
}
