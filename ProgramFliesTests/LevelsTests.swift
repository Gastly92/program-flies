@testable import ProgramFlies
import XCTest

/// The list of levels: visiting a solved
/// one, and playing it again.
@MainActor
final class LevelsTests: XCTestCase {
  /// A level played again saves nothing,
  /// and leads on to the next one.
  func testPlayedAgain() async throws {
    let store = try midway()
    let game = Station(store: store)
    game.again(3)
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
    let store = try midway()
    let game = Station(store: store)
    game.again(2)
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
    game.resume()
    XCTAssertTrue(game.volume.jarred)
    XCTAssertEqual(
      game.volume.folder, "program files"
    )
    game.launch(.notes)()
    game.text = "Clue"
    game.save()
    game.again(3)
    XCTAssertEqual(game.volume.notes, "Clue")
    XCTAssertEqual(
      game.volume.children(of: .root),
      [.programs, .temp, .jar]
    )
    let list = Station(preview: .revisit)
    XCTAssertEqual(list.page, .levels)
    XCTAssertEqual(list.volume.level, 1)
    XCTAssertEqual(list.reached, 3)
    XCTAssertTrue(list.locked(2))
    let marks = [
      ScreenID.solved, .replay, .depart,
    ].map { Station(preview: $0).tag }
    XCTAssertEqual(
      marks, [.solved, .replay, .replay]
    )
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
    let store = try midway()
    store.set(true, forKey: Ledger.robot)
    store.set(
      true, forKey: Ledger.infected
    )
    let game = Station(store: store)
    XCTAssertEqual(game.tabs.count, 6)
    game.again(6)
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
    game.again(7)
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

extension Station {
  /// Plays a solved level again, as the
  /// player does: from the list to its
  /// desktop, then its mark.
  func again(_ level: Int) {
    ask()
    visit(level)()
    open(.solved)
    replay()
  }
}

extension XCTestCase {
  /// A save on 006, the robot's key in.
  func midway() throws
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
}
