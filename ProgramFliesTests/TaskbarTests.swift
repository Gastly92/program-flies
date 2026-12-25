@testable import ProgramFlies
import XCTest

/// The menu the taskbar's fly opens.
@MainActor
final class TaskbarTests: XCTestCase {
  func testPrograms() {
    let lists = (3...7).map {
      Volume(level: $0).programs
    }
    XCTAssertEqual(
      lists,
      [
        [.root], [.root, .trash],
        [.root, .trash, .game],
        [.root, .trash, .game, .notes],
        [
          .root, .trash, .game, .notes,
          .screen,
        ],
      ]
    )
    let menu = Station(preview: .suite)
    XCTAssertEqual(menu.page, .seventh)
    XCTAssertTrue(menu.started)
    let game = Station(preview: .tools)
    XCTAssertEqual(game.page, .fifth)
    XCTAssertTrue(game.started)
    game.launch(.game)()
    XCTAssertEqual(game.page, .game)
    XCTAssertFalse(game.started)
    game.toggle()
    game.launch(.game)()
    XCTAssertEqual(game.page, .game)
    XCTAssertFalse(game.started)
    game.toggle()
    game.launch(.trash)()
    XCTAssertEqual(game.page, .trash)
    game.toggle()
    game.ask()
    XCTAssertEqual(game.page, .reset)
    XCTAssertFalse(game.started)
    game.back()
    XCTAssertEqual(game.page, .trash)
  }
}
