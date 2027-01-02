import Foundation

/// A playing card, 0 to 51: thirteen
/// spades, then hearts, diamonds and
/// clubs, each from the ace up.
struct Card: Codable, Hashable {
  /// The suits' signs, as text and never
  /// as pictures.
  static let signs = [
    "\u{2660}\u{FE0E}", "\u{2665}\u{FE0E}",
    "\u{2666}\u{FE0E}", "\u{2663}\u{FE0E}",
  ]
  private static let marks = [
    "A", "2", "3", "4", "5", "6", "7",
    "8", "9", "10", "J", "Q", "K",
  ]

  let id: Int

  /// 1 for the ace, 13 for the king.
  var rank: Int {
    id % 13 + 1
  }

  var suit: Int {
    id / 13
  }

  /// Hearts and diamonds. The sign says
  /// so too, so color is never the only
  /// clue.
  var red: Bool {
    suit == 1 || suit == 2
  }

  /// What its corner shows: "K" and a
  /// sign, the same in every language.
  var mark: String {
    Self.marks[rank - 1]
  }

  var sign: String {
    Self.signs[suit]
  }

  /// Its name, for VoiceOver.
  var name: String {
    let title = Self.title(rank)
    let family = Self.family(suit)
    return String(
      localized: "\(title) of \(family)"
    )
  }

  /// Whether it goes on `other` in a
  /// pile: one lower, and the other
  /// color.
  func stacks(on other: Self) -> Bool {
    rank == other.rank - 1
      && red != other.red
  }

  /// A rank's name.
  static func title(_ rank: Int) -> String {
    switch rank {
    case 1:
      String(localized: "Ace")
    case 11:
      String(localized: "Jack")
    case 12:
      String(localized: "Queen")
    case 13:
      String(localized: "King")
    default:
      rank.formatted()
    }
  }

  /// A suit's name.
  static func family(_ suit: Int)
    -> String {
    switch suit {
    case 0:
      String(localized: "Spades")
    case 1:
      String(localized: "Hearts")
    case 2:
      String(localized: "Diamonds")
    default:
      String(localized: "Clubs")
    }
  }
}

/// A game of Solitaire: seven piles, the
/// stock and what was drawn from it, and
/// a home for each suit. One card is
/// drawn at a time, and the stock turns
/// over as often as the player likes.
struct Solitaire: Codable, Equatable {
  /// Where a tap can land.
  enum Spot: Codable, Hashable {
    case stock, waste, home, pile(Int)
  }

  /// The deals: seeds whose shuffle can
  /// be won. Each was played to the end
  /// before it was listed here, so no
  /// game is lost before it starts.
  static let deals: [UInt64] = [
    1, 2, 4, 5, 6, 7, 9, 11, 13, 14, 16, 17,
    18, 21, 22, 23, 24, 26, 29, 31, 32, 33,
    34, 36, 39, 40, 41, 42, 43, 44, 46, 48,
    49, 50, 51, 53, 54, 55, 57, 58, 60, 61,
    62, 63, 66, 67, 68, 69, 70, 71, 73, 76,
    78, 79, 81, 82, 83, 84, 86, 87, 88, 91,
    92, 95, 96, 97, 98, 100, 101, 102, 105,
    106, 107, 110, 113, 114, 115, 116, 117,
    118, 119, 121, 122, 123, 124, 126, 128,
    129, 133, 134, 135, 136, 137, 139, 141,
    144, 145, 146, 148, 149, 151, 152, 153,
    155, 156, 157, 163, 164, 166, 169, 172,
    173, 174, 175, 177, 178, 179, 180, 181,
    182, 184, 185, 190, 192, 193, 197, 199,
    202,
  ]

  /// The piles, each from the table up.
  private(set) var piles: [[Card]]
  /// How many cards of each pile lie
  /// face down, from the table up.
  private(set) var hidden: [Int]
  /// The stock. Its last card is drawn
  /// first.
  private(set) var stock: [Card]
  /// What was drawn, the last on top.
  private(set) var waste: [Card] = []
  /// How many cards of each suit are
  /// home.
  private(set) var home = [0, 0, 0, 0]
  /// What the player tapped first.
  private(set) var picked: Spot?
  /// Whether the last tap asked for a
  /// move that is not allowed.
  private(set) var missed = false
  /// Whether this win put a fly in the
  /// jar.
  var prize = false
  /// Which of the deals this is.
  private(set) var deal: Int

  /// Every card is home.
  var won: Bool {
    home.reduce(0, +) == 52
  }

  /// The line under the cards.
  var report: String {
    if won, prize {
      String(localized: """
        You win. A fly was hiding in the \
        deck.
        """)
    } else if won {
      String(localized: """
        You win. Every card is home.
        """)
    } else if missed {
      String(
        localized: "That does not go there."
      )
    } else if picked != nil {
      String(
        localized: "Now click where it goes."
      )
    } else {
      String(localized: """
        Click a pile, then click where it \
        goes.
        """)
    }
  }

  /// The game `deal` always deals, of
  /// the listed ones, which go round.
  init(deal: Int) {
    let nth = deal % Self.deals.count
    self.deal = nth
    var dice = Dice(state: Self.deals[nth])
    var deck = Array(0..<52)
    for last in (1..<52).reversed() {
      let bound = UInt64(last + 1)
      let pick = Int(dice.next() % bound)
      deck.swapAt(last, pick)
    }
    let cards = deck.map(Card.init)
    var heaps: [[Card]] = []
    var next = 0
    for size in 1...7 {
      let heap = cards[next..<next + size]
      heaps.append(Array(heap))
      next += size
    }
    piles = heaps
    hidden = Array(0..<7)
    stock = Array(cards[next...])
  }

  /// A tap. The stock deals a card, or
  /// turns over. Anything else is picked
  /// first, and the next tap says where
  /// it goes. A tap on what is picked
  /// lets go of it.
  mutating func tap(_ spot: Spot) {
    missed = false
    guard !won else {
      return
    }
    guard spot != .stock else {
      picked = nil
      draw()
      return
    }
    guard let from = picked else {
      picked = top(spot) == nil ? nil : spot
      return
    }
    picked = nil
    if from != spot {
      missed = !move(from, to: spot)
    }
  }

  /// The cards that show at `spot`, the
  /// last on top: one at most of those
  /// drawn, and none that are home.
  func shown(_ spot: Spot) -> [Card] {
    switch spot {
    case .waste:
      Array(waste.suffix(1))
    case .pile(let index):
      Array(
        piles[index].dropFirst(hidden[index])
      )
    default:
      []
    }
  }

  private func top(_ spot: Spot) -> Card? {
    shown(spot).last
  }

  private mutating func draw() {
    if let card = stock.popLast() {
      waste.append(card)
    } else {
      stock = waste.reversed()
      waste = []
    }
  }

  private mutating func move(
    _ from: Spot, to spot: Spot
  ) -> Bool {
    switch spot {
    case .home:
      bank(from)
    case .pile(let index):
      lay(from, on: index)
    default:
      false
    }
  }

  /// The top card of `from` goes home,
  /// if it is the next of its suit.
  private mutating func bank(
    _ from: Spot
  ) -> Bool {
    guard let card = top(from),
      card.rank == home[card.suit] + 1
    else { return false }
    take(1, from: from)
    home[card.suit] += 1
    return true
  }

  /// As much of `from` as fits goes on a
  /// pile: the run from the one card
  /// that goes on its top card, or from
  /// a king when it is empty. No two
  /// cards of a run fit the same place.
  private mutating func lay(
    _ from: Spot, on index: Int
  ) -> Bool {
    let run = shown(from)
    let goal = piles[index].last
    let start = run.firstIndex { card in
      goal.map(card.stacks(on:))
        ?? (card.rank == 13)
    }
    guard let start else {
      return false
    }
    let moved = run[start...]
    take(moved.count, from: from)
    piles[index] += moved
    return true
  }

  /// A win, for previews.
  mutating func finish() {
    piles = Array(repeating: [], count: 7)
    hidden = Array(repeating: 0, count: 7)
    stock = []
    waste = []
    home = [13, 13, 13, 13]
    prize = true
  }

  /// Takes cards off the top of `spot`.
  /// A pile then turns its next card
  /// face up.
  private mutating func take(
    _ count: Int, from spot: Spot
  ) {
    guard case .pile(let index) = spot
    else {
      waste.removeLast(count)
      return
    }
    piles[index].removeLast(count)
    let rest = piles[index].count
    hidden[index] = min(
      hidden[index], max(0, rest - 1)
    )
  }
}
