@testable import ProgramFlies
import XCTest

/// The screen saver, and 010, where it
/// first runs.
@MainActor
final class SaverTests: XCTestCase {
  func testOpens() {
    let game = Station(preview: .tenth)
    XCTAssertEqual(
      game.volume.programs,
      [
        .root, .game, .help, .notes,
        .paint, .trash, .saver,
      ]
    )
    game.launch(.saver)()
    XCTAssertTrue(game.asleep)
    XCTAssertEqual(game.page, .tenth)
    XCTAssertTrue(game.panes.isEmpty)
    game.wake()
    XCTAssertFalse(game.asleep)
    game.open(.saverDir)
    game.open(.saverExe)
    XCTAssertTrue(game.asleep)
    XCTAssertEqual(game.page, .saverDir)
    let early = Station(preview: .ninth)
    early.open(.saver)
    XCTAssertFalse(early.asleep)
  }

  func testStartsByItself() {
    let game = Station(preview: .roster)
    XCTAssertTrue(game.started)
    for _ in 1..<Station.calm {
      game.nod()
    }
    XCTAssertFalse(game.asleep)
    game.stir()
    game.nod()
    XCTAssertFalse(game.asleep)
    for _ in 1..<Station.calm {
      game.nod()
    }
    XCTAssertTrue(game.asleep)
    XCTAssertFalse(game.started)
    game.nod()
    game.wake()
    XCTAssertEqual(game.lull, 0)
    let early = Station(preview: .ninth)
    for _ in 0...Station.calm {
      early.nod()
    }
    XCTAssertFalse(early.asleep)
  }

  func testWatch() async throws {
    let store = try XCTUnwrap(
      UserDefaults(suiteName: "SaverTests")
    )
    store.set(true, forKey: Ledger.saver)
    defer {
      store.removePersistentDomain(
        forName: "SaverTests"
      )
    }
    let game = Station(store: store)
    game.lull = 30
    await game.watch(alert: false)
    XCTAssertEqual(game.lull, 0)
    let watch = Task {
      await game.watch(alert: true)
    }
    try await Task.sleep(
      for: .seconds(1.5)
    )
    XCTAssertGreaterThan(game.lull, 0)
    // Cut short a second before the end,
    // as when VoiceOver turns on or the
    // app is left.
    game.lull = Station.calm - 1
    watch.cancel()
    await watch.value
    XCTAssertEqual(
      game.lull, Station.calm - 1
    )
    XCTAssertFalse(game.asleep)
  }

  func testFlightsStayInView() {
    for fly in 0..<9 {
      for minute in 0..<50 {
        let now = Date(
          timeIntervalSince1970:
            Double(minute) * 60
        )
        let spot = Station.flight(fly, now)
        XCTAssertTrue(
          (0...1).contains(spot.x)
            && (0...1).contains(spot.y)
        )
      }
    }
  }

  func testStarsTwinkle() {
    let lots = (0...1).map { lot in
      (0..<40).map { step in
        Station.shine(
          lot,
          Date(
            timeIntervalSinceReferenceDate:
              Double(step) * 0.2
          )
        )
      }
    }
    for lot in lots {
      let high = lot.max() ?? 0
      let low = lot.min() ?? 1
      XCTAssertGreaterThan(high, 0.9)
      XCTAssertLessThan(low, 0.3)
      XCTAssertTrue(lot.allSatisfy {
        (0.1...1.01).contains($0)
      })
    }
    XCTAssertNotEqual(lots[0], lots[1])
  }

  func testTenth() {
    let game = Station(preview: .tenth)
    XCTAssertEqual(
      game.motto,
      "It is quiet again. The good kind."
    )
    game.open(.robot)
    XCTAssertEqual(game.page, .vigil)
    game.launch(.mage)()
    XCTAssertTrue(
      Station(preview: .saver).asleep
    )
    XCTAssertEqual(
      game.volume.children(of: .programs),
      [
        .explorerDir, .sweeperDir,
        .notepadDir, .paintDir,
        .recycleDir, .robotDir, .saverDir,
        .taskbarDir, .antivirusDir,
      ]
    )
    XCTAssertEqual(
      Volume(level: 9).name(of: .snooze),
      "SCREEN SAVER.EXE"
    )
    XCTAssertEqual(
      game.volume.name(of: .saverExe),
      "SCREEN SAVER.EXE"
    )
    XCTAssertEqual(
      game.volume.size(of: .epilogue), 108
    )
    let box = Station(preview: .retort)
    XCTAssertEqual(box.page, .dossier)
    XCTAssertEqual(
      box.quip, "Absolutely not."
    )
  }
}
