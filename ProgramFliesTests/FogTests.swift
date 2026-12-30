@testable import ProgramFlies
import XCTest

/// 009: fog, "Help" on every window, and
/// the robot in quarantine.
@MainActor
final class FogTests: XCTestCase {
  /// A save that has reached 009.
  private func ninth() throws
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
      Ledger.infected, Ledger.clock,
      Ledger.paint,
    ]
    for key in keys {
      store.set(true, forKey: key)
    }
    store.set(
      Volume.renamed, forKey: Ledger.label
    )
    return store
  }

  func testFog() throws {
    let game = Station(store: try ninth())
    XCTAssertEqual(game.page, .ninth)
    XCTAssertTrue(game.volume.captive)
    XCTAssertFalse(game.volume.staffed)
    XCTAssertTrue(game.seized)
    XCTAssertFalse(
      game.volume.programs.contains(.help)
    )
    game.open(.snooze)
    XCTAssertEqual(game.page, .refused)
    game.back()
    XCTAssertEqual(game.page, .ninth)
    game.launch(.mage)()
    XCTAssertEqual(game.page, .tock)
    XCTAssertEqual(game.front, .mage)
    game.close()
    game.open(.help)
    game.open(.robotExe)
    XCTAssertEqual(game.page, .ninth)
    for level in [8, 10] {
      let disk = Volume(level: level)
      XCTAssertFalse(disk.captive)
      XCTAssertFalse(disk.seized)
      XCTAssertTrue(disk.staffed)
    }
  }

  func testTerminal() async throws {
    let store = try ninth()
    let game = Station(store: store)
    game.toggle()
    XCTAssertFalse(game.started)
    XCTAssertEqual(game.page, .terminal)
    XCTAssertTrue(game.seized)
    XCTAssertEqual(
      game.label(.terminal), "Terminal"
    )
    XCTAssertEqual(game.typed(false), 1)
    XCTAssertEqual(game.typed(true), 6)
    let early = Station(store: store)
    XCTAssertFalse(early.seized)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .ninth)
    XCTAssertFalse(game.seized)
    game.toggle()
    XCTAssertTrue(game.started)
    XCTAssertEqual(
      game.volume.programs.last, .help
    )
  }

  func testTerminalClosedEarly() throws {
    let game = Station(store: try ninth())
    game.toggle()
    game.toggle()
    XCTAssertEqual(game.tabs, [.terminal])
    game.close()
    XCTAssertFalse(game.seized)
    game.toggle()
    XCTAssertTrue(game.started)
  }

  func testQuarantine() {
    let game = Station(preview: .studio)
    let disk = game.volume
    XCTAssertTrue(disk.captive)
    XCTAssertEqual(
      disk.children(of: .antivirusDir),
      [.quarantine, .antivirusExe]
    )
    XCTAssertTrue(
      disk.children(of: .robotDir).isEmpty
    )
    XCTAssertEqual(
      disk.children(of: .quarantine),
      [.robotExe]
    )
    XCTAssertEqual(
      disk.parent(of: .quarantine),
      .antivirusDir
    )
    XCTAssertEqual(
      disk.path(of: .quarantine),
      "C:\\Program Files\\TotallySafe "
        + "Antivirus\\QUARANTINE"
    )
    XCTAssertEqual(
      disk.size(of: .quarantine), 819_200
    )
    var free = disk
    free.rescued = true
    XCTAssertEqual(
      free.size(of: .drive),
      disk.size(of: .drive)
    )
    XCTAssertEqual(
      free.children(of: .robotDir),
      [.robotExe]
    )
    XCTAssertTrue(
      free.children(of: .quarantine)
        .isEmpty
    )
  }

  func testDossier() throws {
    let store = try ninth()
    store.set(true, forKey: Ledger.menu)
    let game = Station(store: store)
    game.launch(.help)()
    XCTAssertEqual(game.label(.help), "Help")
    game.open(.void)
    game.open(.myth)
    XCTAssertEqual(game.front, .help)
    game.open(.missing)
    game.open(.quarantine)
    XCTAssertEqual(game.front, .root)
    game.release()
    XCTAssertTrue(game.volume.captive)
    game.open(.robotExe)
    XCTAssertEqual(game.page, .jailed)
    game.study()
    XCTAssertEqual(game.page, .dossier)
    XCTAssertNil(game.quip)
    let quips = (0...2).map { box in
      game.poke(box)()
      return game.quip
    }
    XCTAssertEqual(
      quips,
      [
        "That cannot be turned off.",
        "I was not built with one.",
        "Absolutely not.",
      ]
    )
    game.back()
    XCTAssertEqual(game.page, .quarantine)
  }

  func testRescue() async throws {
    let store = try ninth()
    store.set(true, forKey: Ledger.menu)
    let game = Station(store: store)
    game.launch(.help)()
    game.open(.missing)
    game.open(.quarantine)
    game.open(.robotExe)
    game.study()
    XCTAssertNil(game.quip)
    game.release()
    XCTAssertEqual(game.page, .quarantine)
    XCTAssertFalse(game.volume.captive)
    XCTAssertEqual(game.notice, .balloon)
    XCTAssertTrue(game.motto.hasPrefix(
      "Your windows have their names"
    ))
    game.focus(.help)()
    XCTAssertEqual(game.page, .settled)
    game.open(.robotExe)
    XCTAssertEqual(game.page, .thanks)
    XCTAssertEqual(game.notice, .quiet)
    let next = Station(store: store)
    XCTAssertTrue(next.volume.rescued)
    next.open(.snooze)
    XCTAssertEqual(next.page, .snooze)
    next.open(.dozing)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .dozed)
    next.finish()
    XCTAssertEqual(next.page, .lull)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .tenth)
    XCTAssertEqual(
      Station(store: store).volume.level, 10
    )
  }

  func testPlayedAgain() throws {
    let store = try ninth()
    store.set(true, forKey: Ledger.saver)
    let game = Station(store: store)
    XCTAssertEqual(game.volume.level, 10)
    XCTAssertTrue(game.volume.guided)
    game.ask()
    game.visit(9)()
    XCTAssertTrue(game.volume.captive)
    game.toggle()
    game.vanish()
    game.study()
    game.release()
    XCTAssertFalse(game.volume.captive)
    let again = Station(store: store)
    XCTAssertTrue(again.volume.captive)
    XCTAssertTrue(again.seized)
    game.open(.dozed)
    game.finish()
    XCTAssertEqual(game.volume.level, 10)
    game.ask()
    game.open(.reset)
    game.open(.erase)
    game.restart()
    let fresh = Station(store: store)
    XCTAssertEqual(fresh.volume.level, 1)
    XCTAssertFalse(fresh.volume.helped)
  }
}
