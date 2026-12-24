@testable import ProgramFlies
import XCTest

/// The menu the taskbar's fly opens.
@MainActor
final class TaskbarTests: XCTestCase {
  /// The taskbar's menu lists what is
  /// installed, and keeps a draft when
  /// its program is already open.
  func testPrograms() {
    let lists = (3...5).map {
      Volume(level: $0).programs
    }
    XCTAssertEqual(
      lists,
      [
        [.root], [.root, .trash],
        [.root, .trash, .finale],
      ]
    )
    let game = Station(preview: .tools)
    XCTAssertEqual(game.page, .fifth)
    XCTAssertTrue(game.started)
    game.launch(.finale)()
    XCTAssertEqual(game.page, .finale)
    XCTAssertFalse(game.started)
    game.text = "Draft"
    game.toggle()
    game.launch(.finale)()
    XCTAssertFalse(game.started)
    XCTAssertEqual(game.text, "Draft")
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
