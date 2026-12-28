@testable import ProgramFlies
import XCTest

/// 008 and 009: the stopped clock, the
/// wizard who lives in it, Paint and
/// what is left for now.
@MainActor
final class ClockTests: XCTestCase {
  /// A save that has reached 008.
  private func eighth() throws
    -> UserDefaults {
    let name = UUID().uuidString
    let store = try XCTUnwrap(
      UserDefaults(suiteName: name)
    )
    addTeardownBlock {
      UserDefaults.standard
        .removePersistentDomain(
          forName: name
        )
    }
    store.set(
      true, forKey: "desktop.cured.v1"
    )
    return store
  }

  /// Answers Magic 101 from the first
  /// question on.
  private func recite(
    _ picks: [Int], to game: Station
  ) {
    game.open(.planet)
    for pick in picks {
      game.answer(pick)()
    }
  }

  func testStopped() throws {
    let game = Station(store: try eighth())
    XCTAssertEqual(game.page, .eighth)
    XCTAssertTrue(game.volume.stopped)
    XCTAssertTrue(game.volume.haunted)
    XCTAssertFalse(
      Volume(level: 7).haunted
    )
    XCTAssertEqual(
      game.motto,
      "The clock has stopped. I did not "
        + "touch it."
    )
    game.open(.easel)
    XCTAssertEqual(game.page, .unset)
    XCTAssertEqual(game.front, .menu)
    game.back()
    XCTAssertEqual(game.page, .eighth)
    game.open(.robot)
    XCTAssertEqual(game.page, .skeptic)
    XCTAssertEqual(game.notice, .quiet)
    game.close()
    game.answer(1)()
    XCTAssertEqual(game.page, .eighth)
    XCTAssertEqual(game.volume.level, 8)
  }

  func testMagic() throws {
    let store = try eighth()
    let game = Station(store: store)
    game.launch(.mage)()
    XCTAssertEqual(game.page, .mage)
    XCTAssertEqual(
      game.label(.mage), "Clock Wizard"
    )
    XCTAssertEqual(
      game.symbol(.mage), "Wizard"
    )
    recite([0], to: game)
    XCTAssertEqual(game.page, .flunk)
    recite([1], to: game)
    XCTAssertEqual(game.page, .knock)
    game.launch(.mage)()
    XCTAssertEqual(game.page, .knock)
    recite([1, 1, 2, 1], to: game)
    XCTAssertEqual(game.page, .flunk)
    XCTAssertFalse(game.volume.timed)
    XCTAssertFalse(
      Station(store: store).volume.timed
    )
    recite([1, 1, 2, 0], to: game)
    XCTAssertEqual(game.page, .adept)
    XCTAssertTrue(game.volume.timed)
    XCTAssertFalse(game.volume.stopped)
    XCTAssertEqual(game.tabs, [.mage])
    XCTAssertEqual(
      game.motto,
      "The clock runs. It was not me."
    )
    game.close()
    XCTAssertEqual(game.page, .eighth)
    game.launch(.mage)()
    XCTAssertEqual(game.page, .adept)
    let next = Station(store: store)
    XCTAssertTrue(next.volume.timed)
    next.open(.easel)
    XCTAssertEqual(next.page, .easel)
    XCTAssertEqual(next.front, .setup)
  }

  func testPaint() async throws {
    let store = try eighth()
    store.set(
      true, forKey: "desktop.clock.v1"
    )
    let game = Station(store: store)
    game.open(.easel)
    game.open(.priming)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .primed)
    game.finish()
    XCTAssertEqual(game.page, .drift)
    XCTAssertEqual(game.volume.level, 9)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .ninth)
    XCTAssertEqual(
      game.motto, "It is still installed."
    )
    let next = Station(store: store)
    XCTAssertEqual(next.page, .ninth)
    XCTAssertEqual(
      next.volume.icons, [.epilogue]
    )
    XCTAssertEqual(
      next.volume.programs,
      [.root, .trash, .game, .notes, .paint]
    )
    next.open(.robot)
    XCTAssertEqual(next.page, .vigil)
    next.launch(.mage)()
    XCTAssertEqual(next.page, .adept)
    next.open(.paintExe)
    XCTAssertEqual(next.page, .paint)
    XCTAssertEqual(
      next.label(.paint), "Paint"
    )
    XCTAssertEqual(
      next.symbol(.paintExe), "Paint"
    )
    next.open(.easel)
    XCTAssertEqual(next.page, .paint)
    next.ask()
    next.restart()
    let fresh = Station(store: store)
    XCTAssertEqual(fresh.volume.level, 1)
    XCTAssertFalse(fresh.volume.timed)
  }

  func testSketch() {
    var page = Sketch()
    XCTAssertEqual(page.count, 0)
    page.dab(CGPoint(x: 5, y: 25))
    XCTAssertEqual(page.dots[12], 1)
    page.dab(CGPoint(x: -1, y: 5))
    page.dab(CGPoint(x: 5, y: 240))
    XCTAssertEqual(page.count, 1)
    page.ink = 0
    page.dab(CGPoint(x: 19, y: 39))
    XCTAssertEqual(page.count, 0)
    let game = Station(preview: .doodle)
    XCTAssertEqual(game.page, .paint)
    XCTAssertEqual(game.sketch.count, 52)
    game.dip(3)()
    let touch = game.daub(\CGPoint.self)
    touch(CGPoint(x: 239, y: 239))
    XCTAssertEqual(game.sketch.dots.last, 3)
    game.blank()
    XCTAssertEqual(game.sketch.count, 0)
    XCTAssertEqual(game.sketch.ink, 3)
    game.sketch.doodle()
    game.page = .reset
    game.restart()
    XCTAssertEqual(game.sketch, Sketch())
    let menu = Station(preview: .studio)
    XCTAssertEqual(menu.page, .ninth)
    XCTAssertTrue(menu.started)
  }

  func testHistory() {
    let disk = Volume(showing: .nook)
    XCTAssertEqual(disk.level, 9)
    XCTAssertTrue(disk.timed)
    XCTAssertEqual(disk.title, "Level 009")
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .trove, .deed]
    )
    XCTAssertEqual(
      disk.children(of: .trove).last, .nook
    )
    XCTAssertEqual(
      disk.children(of: .nook)
        .map(disk.name(of:)),
      [
        "WALLPAPER.BMP", "README.TXT",
        "SOLUTION.TXT",
      ]
    )
    let pages = [ScreenID.trove, .nook]
    XCTAssertEqual(
      pages.map(disk.path(of:)),
      ["C:\\History", "C:\\History\\008"]
    )
    XCTAssertEqual(
      pages.map(disk.parent(of:)),
      [.root, .trove]
    )
    XCTAssertTrue(ScreenID.nook.sealed)
    XCTAssertEqual(
      disk.children(of: .programs).last,
      .paintDir
    )
    XCTAssertEqual(
      ScreenID.easel.kind, "Application"
    )
    XCTAssertEqual(
      ScreenID.drizzle.kind, "Bitmap Image"
    )
    XCTAssertEqual(
      Volume(level: 8).name(of: .easel),
      "PAINT.EXE"
    )
    XCTAssertEqual(
      disk.size(of: .missive), 85
    )
    XCTAssertNil(ScreenID.mage.spell)
    XCTAssertNil(ScreenID.banish.lesson)
  }
}
