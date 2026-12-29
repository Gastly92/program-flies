@testable import ProgramFlies
import XCTest

/// A picture of every screen (`ScreenID`) in
/// each look (see `Looks`), set up by
/// `TestScreens`.
@MainActor
final class SnapshotTests: XCTestCase {
  func testReplay() throws {
    guard try SnapshotOS.matches() else {
      return
    }
    let game = Station(preview: .fourth)
    game.parked = Volume(level: 7)
    game.volume.restored = true
    game.ask()
    game.visit(4)()
    XCTAssertTrue(game.replayPrompt)
    let view = ScreenHost(
      station: game,
      screen: .levels,
      jumpable: false
    )
    Looks.check(view, named: "restart")
  }

  func testEveryScreen() throws {
    guard try SnapshotOS.matches() else {
      return
    }
    for screen in ScreenID.allCases {
      let page = TestScreens.page(screen)
      let name = screen.rawValue
      Looks.check(page, named: name)
    }
  }
}
