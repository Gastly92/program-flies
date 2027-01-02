@testable import ProgramFlies
import XCTest

/// The fly a first win at Solitaire puts
/// in the jar.
@MainActor
final class MothTests: XCTestCase {
  /// The fly from the deck takes a name,
  /// and Start Over forgets it all.
  func testThird() throws {
    let store = try gala(done: true)
    store.set(true, forKey: Ledger.ace)
    let game = Station(store: store)
    game.open(.jar)
    game.open(.moth)
    XCTAssertEqual(game.page, .rename)
    XCTAssertEqual(game.draft, Volume.moth)
    XCTAssertFalse(game.locked)
    game.draft = "Ace"
    game.rename()
    XCTAssertEqual(game.page, .jar)
    let disk = Station(store: store).volume
    XCTAssertEqual(disk.third, "Ace")
    XCTAssertEqual(
      disk.children(of: .jar), [.moth]
    )
    game.again(9)
    XCTAssertEqual(game.volume.third, "Ace")
    XCTAssertTrue(game.volume.ace)
    game.resume()
    let dealt = game.cards.deal
    game.ask()
    game.open(.reset)
    game.open(.erase)
    game.restart()
    XCTAssertEqual(
      game.cards,
      Solitaire(deal: dealt + 1)
    )
    let last = Station(store: store)
    XCTAssertFalse(last.volume.ace)
    XCTAssertEqual(
      last.volume.third, Volume.moth
    )
    let shown = Station(preview: .moth)
    XCTAssertEqual(
      shown.draft, Volume.moth
    )
    XCTAssertEqual(
      shown.volume.children(of: .jar),
      [.pest, .gnat, .moth]
    )
    let won = Station(preview: .triumph)
    XCTAssertTrue(won.cards.won)
    XCTAssertEqual(won.page, .cards)
    let held = Station(preview: .chosen)
    XCTAssertEqual(held.cards.picked, .waste)
  }
}
