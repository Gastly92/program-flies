@testable import ProgramFlies
import XCTest

/// Solitaire's cards and rules.
final class CardsTests: XCTestCase {
  /// The shuffle is the one the deals
  /// were checked with: the same cards
  /// in the same places.
  func testDeals() {
    let first = Solitaire(deal: 0)
    XCTAssertEqual(
      first.piles.prefix(4).map {
        $0.map(\.id)
      },
      [
        [19], [8, 16], [33, 20, 43],
        [23, 18, 47, 10],
      ]
    )
    XCTAssertEqual(
      first.hidden, [0, 1, 2, 3, 4, 5, 6]
    )
    XCTAssertEqual(first.stock.count, 24)
    let second = Solitaire(deal: 1)
    XCTAssertEqual(
      second.stock.suffix(5).map(\.id),
      [25, 15, 1, 20, 34]
    )
    let count = Solitaire.deals.count
    XCTAssertEqual(count, 128)
    XCTAssertEqual(
      Solitaire(deal: count), first
    )
    XCTAssertEqual(
      Solitaire(deal: count + 1).deal, 1
    )
  }

  func testCards() {
    let king = Card(id: 12)
    let queen = Card(id: 24)
    let ten = Card(id: 48)
    XCTAssertEqual(king.mark, "K")
    XCTAssertEqual(king.sign, Card.signs[0])
    XCTAssertEqual(
      king.name, "King of Spades"
    )
    XCTAssertEqual(
      queen.name, "Queen of Hearts"
    )
    XCTAssertEqual(ten.name, "10 of Clubs")
    XCTAssertEqual(
      Card(id: 36).name, "Jack of Diamonds"
    )
    XCTAssertEqual(
      Card(id: 0).name, "Ace of Spades"
    )
    XCTAssertTrue(queen.stacks(on: king))
    XCTAssertFalse(king.stacks(on: queen))
    XCTAssertFalse(
      Card(id: 11).stacks(on: king)
    )
    XCTAssertTrue(queen.red)
    XCTAssertFalse(ten.red)
  }

  /// A deal played to the end, a tap at
  /// a time, is won, and stays won.
  func testWon() {
    var game = Solitaire(deal: Deal.nth)
    XCTAssertEqual(
      game.report,
      """
      Click a pile, then click where it \
      goes.
      """
    )
    for letter in Deal.taps {
      XCTAssertFalse(game.won)
      game.tap(Deal.spot(letter))
      XCTAssertFalse(game.missed)
    }
    XCTAssertTrue(game.won)
    XCTAssertEqual(
      game.home, [13, 13, 13, 13]
    )
    XCTAssertEqual(
      game.report,
      "You win. Every card is home."
    )
    XCTAssertEqual(
      game.label(.stock), "Stock, empty"
    )
    XCTAssertEqual(
      game.label(.pile(2)), "Pile 3, empty"
    )
    XCTAssertEqual(
      game.shelf(1), "Hearts, up to King"
    )
    let still = game
    game.tap(.stock)
    game.tap(.pile(0))
    XCTAssertEqual(game, still)
    game.prize = true
    XCTAssertEqual(
      game.report,
      """
      You win. A fly was hiding in the \
      deck.
      """
    )
  }

  /// A game is saved whole.
  func testSaved() throws {
    var game = Solitaire(deal: 3)
    game.tap(.stock)
    game.tap(.waste)
    let data = try JSONEncoder()
      .encode(game)
    let copy = try JSONDecoder().decode(
      Solitaire.self, from: data
    )
    XCTAssertEqual(copy, game)
    XCTAssertEqual(copy.picked, .waste)
    game.finish()
    XCTAssertTrue(game.won)
    XCTAssertTrue(game.prize)
  }

  /// What VoiceOver says of a new game.
  func testSpoken() {
    var game = Solitaire(deal: 0)
    XCTAssertEqual(
      game.label(.waste), "No card drawn"
    )
    XCTAssertEqual(
      game.label(.stock), "Stock"
    )
    XCTAssertEqual(
      game.shelf(0), "Spades, none home"
    )
    XCTAssertEqual(
      game.label(.pile(0)),
      "Pile 1: 7 of Hearts"
    )
    XCTAssertEqual(
      game.label(.pile(1)),
      """
      Pile 2: 1 face down, then 4 of \
      Hearts
      """
    )
    game.tap(.stock)
    let drawn = game.shown(.waste)
    XCTAssertEqual(drawn.count, 1)
    XCTAssertEqual(game.stock.count, 23)
    XCTAssertEqual(
      game.label(.waste),
      "Drawn: \(drawn[0].name)"
    )
  }

  /// Picking, letting go, and what does
  /// not go where it is put.
  func testTaps() {
    var game = Solitaire(deal: 0)
    game.tap(.waste)
    game.tap(.home)
    XCTAssertNil(game.picked)
    game.tap(.pile(0))
    XCTAssertEqual(game.picked, .pile(0))
    XCTAssertEqual(
      game.report,
      "Now click where it goes."
    )
    game.tap(.pile(0))
    XCTAssertNil(game.picked)
    XCTAssertFalse(game.missed)
    game.tap(.pile(0))
    game.tap(.waste)
    XCTAssertTrue(game.missed)
    XCTAssertEqual(
      game.report,
      "That does not go there."
    )
    game.tap(.pile(0))
    game.tap(.home)
    XCTAssertTrue(game.missed)
    game.tap(.pile(0))
    game.tap(.pile(1))
    XCTAssertTrue(game.missed)
    game.tap(.pile(0))
    game.tap(.stock)
    XCTAssertNil(game.picked)
    XCTAssertFalse(game.missed)
    XCTAssertEqual(game.stock.count, 23)
    for _ in 0..<23 {
      game.tap(.stock)
    }
    XCTAssertTrue(game.stock.isEmpty)
    game.tap(.stock)
    XCTAssertEqual(game.stock.count, 24)
    XCTAssertTrue(game.shown(.waste).isEmpty)
    XCTAssertTrue(game.shown(.home).isEmpty)
  }
}
