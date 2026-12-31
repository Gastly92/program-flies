@testable import ProgramFlies
import XCTest

/// The list of levels: going back to
/// one, and on again.
@MainActor
final class LevelsTests: XCTestCase {
  /// A save on 006, the robot's key in.
  private func sixth() throws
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
    let keys = [
      Ledger.receipt, Ledger.taskbar,
      Ledger.junk, Ledger.bin,
      Ledger.restored, Ledger.sweeper,
      Ledger.update, Ledger.unlocked,
    ]
    for key in keys {
      store.set(true, forKey: key)
    }
    store.set(
      "program files", forKey: Ledger.label
    )
    return store
  }

  func testThereAndBack() throws {
    let store = try sixth()
    let game = Station(store: store)
    XCTAssertEqual(game.reached, 6)
    game.visit(2)()
    XCTAssertEqual(game.page, .sixth)
    game.open(.root)
    game.ask()
    XCTAssertEqual(game.page, .levels)
    XCTAssertTrue(game.solved(5))
    XCTAssertFalse(game.solved(6))
    game.visit(3)()
    XCTAssertEqual(game.page, .third)
    XCTAssertTrue(game.panes.isEmpty)
    XCTAssertEqual(game.reached, 6)
    XCTAssertTrue(game.volume.cluttered)
    XCTAssertEqual(
      game.volume.folder, "program files"
    )
    let again = Station(store: store)
    XCTAssertEqual(again.page, .third)
    XCTAssertEqual(again.reached, 6)
    game.ask()
    game.visit(6)()
    XCTAssertEqual(game.page, .sixth)
    XCTAssertTrue(game.volume.unlocked)
    XCTAssertNil(game.parked)
    XCTAssertEqual(
      Station(store: store).page, .sixth
    )
  }

  /// A level played again saves nothing,
  /// and leads on to the next one.
  func testPlayedAgain() async throws {
    let store = try sixth()
    let game = Station(store: store)
    game.ask()
    game.visit(3)()
    game.open(.junk)
    game.discard(.junk)()
    game.purge()
    XCTAssertFalse(game.volume.cluttered)
    XCTAssertTrue(
      Station(store: store).volume.cluttered
    )
    game.open(.bin)
    game.open(.binning)
    await game.animate(reduced: true)
    game.finish()
    XCTAssertTrue(game.volume.binned)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .fourth)
    XCTAssertEqual(
      Station(store: store).page, .fourth
    )
    game.open(.trash)
    game.restore()
    XCTAssertEqual(
      game.volume.children(of: .temp),
      [.sweeper]
    )
    XCTAssertTrue(
      Station(store: store).volume.binned
    )
    game.open(.sweeper)
    game.open(.loading)
    await game.animate(reduced: true)
    game.finish()
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .root)
    XCTAssertEqual(game.tabs.count, 2)
    game.leave(.root)
    game.leave(.trash)
    game.update()
    XCTAssertEqual(game.page, .halting)
    XCTAssertEqual(game.volume.level, 6)
    XCTAssertNil(game.parked)
    XCTAssertTrue(game.volume.unlocked)
    XCTAssertEqual(
      store.integer(forKey: Ledger.spot), 0
    )
    XCTAssertEqual(
      Station(store: store).page, .sixth
    )
  }

  /// The flies and Notepad's page are the
  /// same on every level. The folder's
  /// name is not.
  func testShared() throws {
    let store = try sixth()
    let game = Station(store: store)
    game.ask()
    game.visit(2)()
    XCTAssertEqual(
      game.volume.folder, Volume.original
    )
    game.menu(.pest)()
    game.delete()
    game.open(.programs)
    game.inspect(.programs)()
    game.draft = "Program Files"
    game.rename()
    XCTAssertTrue(game.volume.fixed)
    XCTAssertEqual(
      store.string(forKey: Ledger.label),
      "program files"
    )
    game.ask()
    game.visit(6)()
    XCTAssertTrue(game.volume.jarred)
    XCTAssertEqual(
      game.volume.folder, "program files"
    )
    game.launch(.notes)()
    game.text = "Clue"
    game.save()
    game.ask()
    game.visit(3)()
    XCTAssertEqual(game.volume.notes, "Clue")
    XCTAssertEqual(
      game.volume.children(of: .root),
      [.programs, .temp, .jar]
    )
    let list = Station(preview: .revisit)
    XCTAssertEqual(list.page, .levels)
    XCTAssertEqual(list.volume.level, 1)
    XCTAssertEqual(list.reached, 3)
    XCTAssertTrue(list.solved(2))
    let plain = Station(preview: .levels)
    XCTAssertEqual(plain.reached, 2)
  }

  /// Nine levels to a page, and the list
  /// opens on the one in play.
  func testPages() {
    XCTAssertEqual(
      [1, 9, 10].map(Station.album),
      [0, 0, 1]
    )
    let game = Station(preview: .tenth)
    XCTAssertEqual(game.albums, 2)
    game.ask()
    XCTAssertEqual(game.album, 1)
    game.flip(1)()
    XCTAssertEqual(game.album, 1)
    game.flip(-1)()
    XCTAssertEqual(game.album, 0)
    game.flip(-1)()
    XCTAssertEqual(game.album, 0)
    let swipe = game.swipe(\CGSize.self)
    swipe(CGSize(width: -30, height: 0))
    swipe(CGSize(width: -60, height: 90))
    XCTAssertEqual(game.album, 0)
    swipe(CGSize(width: -60, height: 9))
    XCTAssertEqual(game.album, 1)
    swipe(CGSize(width: 60, height: 9))
    XCTAssertEqual(game.album, 0)
    game.visit(9)()
    game.ask()
    XCTAssertEqual(game.album, 0)
    XCTAssertEqual(game.albums, 2)
    let early = Station(preview: .ninth)
    XCTAssertEqual(early.albums, 1)
    let list = [
      ScreenID.gallery, .annex,
    ].map { Station(preview: $0) }
    XCTAssertEqual(
      list.map(\.page), [.levels, .levels]
    )
    XCTAssertEqual(
      list.map(\.album), [0, 1]
    )
  }

  /// 007 again: the antivirus is not yet
  /// installed. Back on the real 007, its
  /// windows are.
  func testSeventh() async throws {
    let store = try sixth()
    store.set(true, forKey: Ledger.robot)
    store.set(
      true, forKey: Ledger.infected
    )
    let game = Station(store: store)
    XCTAssertEqual(game.tabs.count, 6)
    game.ask()
    game.visit(6)()
    XCTAssertTrue(game.tabs.isEmpty)
    game.open(.robot)
    game.enter()
    XCTAssertEqual(game.page, .robot)
    game.code = Volume.key
    game.enter()
    XCTAssertEqual(
      store.integer(forKey: Ledger.spot), 6
    )
    game.open(.wiring)
    await game.animate(reduced: true)
    game.finish()
    XCTAssertEqual(game.page, .gale)
    await game.animate(reduced: true)
    XCTAssertEqual(game.tabs.count, 6)
    XCTAssertTrue(game.volume.plagued)
    for app in game.tabs {
      game.leave(app)
    }
    XCTAssertEqual(game.page, .squall)
    await game.animate(reduced: true)
    game.ask()
    game.visit(7)()
    XCTAssertFalse(game.volume.infected)
    game.open(.quack)
    game.open(.dosing)
    await game.animate(reduced: true)
    game.finish()
    XCTAssertEqual(game.tabs.count, 9)
    XCTAssertEqual(
      Ledger.load(store).level, 8
    )
  }
}
