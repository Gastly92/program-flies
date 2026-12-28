@testable import ProgramFlies
import XCTest

/// Several windows at once, and their
/// buttons on the taskbar.
@MainActor
final class PanesTests: XCTestCase {
  func testWindows() {
    let game = Station(preview: .tools)
    XCTAssertEqual(game.tabs, [])
    XCTAssertNil(game.front)
    game.open(.root)
    game.open(.game)
    game.open(.trash)
    XCTAssertEqual(
      game.tabs, [.root, .game, .trash]
    )
    XCTAssertEqual(game.page, .trash)
    game.open(.programs)
    XCTAssertEqual(
      game.panes.map(\.page),
      [.game, .trash, .programs]
    )
    XCTAssertEqual(
      game.tabs, [.root, .game, .trash]
    )
    game.focus(.game)()
    XCTAssertEqual(game.page, .game)
    game.focus(.setup)()
    XCTAssertEqual(game.page, .game)
    game.close()
    XCTAssertEqual(game.page, .programs)
    game.launch(.trash)()
    XCTAssertEqual(game.page, .trash)
    game.leave(.trash)
    game.leave(.root)
    XCTAssertEqual(game.page, .fifth)
    game.close()
    XCTAssertEqual(game.page, .fifth)
  }

  /// A menu or a message goes as soon as
  /// anything else shows.
  func testDialogs() {
    let game = Station(preview: .tools)
    game.open(.root)
    game.ask()
    XCTAssertEqual(game.page, .levels)
    XCTAssertEqual(game.tabs, [.root])
    game.focus(.menu)()
    XCTAssertEqual(game.page, .levels)
    game.focus(.root)()
    XCTAssertEqual(game.page, .root)
    XCTAssertEqual(game.panes.count, 1)
    game.ask()
    game.open(.game)
    XCTAssertEqual(game.panes.count, 2)
    game.ask()
    game.back()
    XCTAssertEqual(game.page, .game)
  }

  /// Back, on a file, closes its window.
  func testFiles() {
    let game = Station(preview: .tools)
    game.open(.pending)
    XCTAssertEqual(game.front, .pending)
    game.close()
    XCTAssertEqual(game.page, .fifth)
    let later = Station(preview: .suite)
    later.open(.root)
    later.open(.deed)
    XCTAssertEqual(later.panes.count, 2)
    later.back()
    XCTAssertEqual(later.page, .root)
    XCTAssertEqual(later.tabs, [.root])
  }

  func testShelves() {
    let game = Station(preview: .outbreak)
    XCTAssertEqual(game.tabs.count, 9)
    XCTAssertEqual(
      game.shown, [.stuck, .fine, .maze]
    )
    XCTAssertTrue(game.more)
    game.turn(1)()
    game.turn(1)()
    XCTAssertEqual(game.leaf, 2)
    XCTAssertFalse(game.more)
    game.turn(1)()
    XCTAssertEqual(game.leaf, 2)
    game.turn(-1)()
    XCTAssertEqual(
      game.shown, [.doubt, .plea, .nag]
    )
    let pile = Station(preview: .pile)
    XCTAssertEqual(pile.leaf, 1)
    XCTAssertEqual(pile.page, .nag)
    let back = pile.turn(-1)
    back()
    back()
    XCTAssertEqual(pile.shelf, 0)
    XCTAssertEqual(
      pile.shown, [.stuck, .fine, .maze]
    )
    pile.shelf = -4
    XCTAssertEqual(pile.leaf, 0)
    XCTAssertEqual(pile.shown.count, 3)
    pile.turn(1)()
    XCTAssertEqual(pile.leaf, 1)
    pile.leave(.nag)
    pile.leave(.plea)
    pile.leave(.doubt)
    XCTAssertEqual(pile.leaf, 0)
    XCTAssertEqual(pile.shown.count, 3)
    back()
    XCTAssertEqual(pile.shown.count, 3)
    let held = Station(preview: .offer)
    XCTAssertEqual(held.offered, .stuck)
    held.focus(.stuck)()
    XCTAssertNil(held.offered)
    held.offer(.stuck)()
    XCTAssertEqual(held.offered, .stuck)
  }

  func testLabels() {
    let game = Station(preview: .tools)
    let apps: [ScreenID] = [
      .root, .trash, .game, .notes, .robot,
      .setup, .nag,
    ]
    XCTAssertEqual(
      apps.map(game.label),
      [
        "File Explorer", "Recycle Bin",
        "Fly Sweeper", "Notepad", "Robot",
        "Setup", "TotallySafe Antivirus",
      ]
    )
    XCTAssertEqual(
      game.label(.pending), "README.TXT"
    )
    let late = Station(preview: .notes)
    XCTAssertEqual(
      late.label(.notes), Volume.notes
    )
    let pages: [ScreenID] = [
      .fault, .rename, .wiring, .wired,
      .surely, .haul, .deed, .eighth,
      .binned, .emptied,
    ]
    XCTAssertEqual(
      pages.map(\.app),
      [
        .menu, .menu, .setup, .setup,
        .doubt, .haul, .deed, .desktop,
        .setup, .emptied,
      ]
    )
  }

  func testDragging() throws {
    let game = Station(preview: .memo)
    let move = game.drag(\CGSize.self)
    let drop: (CGSize) -> Void = game.drop()
    let pull = CGSize(width: 30, height: 200)
    func place() throws -> CGSize {
      try game.place(
        XCTUnwrap(game.panes.last)
      )
    }
    move(pull)
    XCTAssertEqual(try place().height, 0)
    game.fit(CGSize(width: 390, height: 780))
    game.frame(.memo)(
      CGSize(width: 390, height: 280)
    )
    move(pull)
    XCTAssertEqual(
      try place(),
      CGSize(width: 10, height: 200)
    )
    drop(pull)
    move(CGSize(width: 0, height: 900))
    XCTAssertEqual(try place().height, 500)
    drop(pull)
    game.fit(CGSize(width: 390, height: 400))
    XCTAssertEqual(try place().height, 120)
    game.frame(.memo)(
      CGSize(width: 390, height: 600)
    )
    XCTAssertEqual(try place().height, 0)
    move(CGSize(width: -900, height: -900))
    XCTAssertEqual(
      try place(),
      CGSize(width: -32, height: 0)
    )
    game.frame(.memo)(
      CGSize(width: 300, height: 200)
    )
    move(CGSize(width: 900, height: 0))
    XCTAssertEqual(try place().width, 100)
    game.frame(.root)(.zero)
    game.close()
    move(pull)
    XCTAssertEqual(game.panes.count, 0)
    game.open(.memo)
    game.open(.root)
    XCTAssertEqual(
      try place(),
      CGSize(width: -10, height: 44)
    )
  }
}
