@testable import ProgramFlies
import XCTest

@MainActor
final class AppLaunchTests: XCTestCase {
  func testProgressAcrossLaunches()
    async throws {
    let name = UUID().uuidString
    let store = try XCTUnwrap(
      UserDefaults(suiteName: name)
    )
    defer {
      store.removePersistentDomain(
        forName: name
      )
    }
    func launch() -> Station {
      AppLaunch(
        arguments: ["-showScreen", "second"],
        defaults: store
      ).station
    }
    XCTAssertEqual(launch().page, .desktop)
    let key = "afterHours.v1"
    store.set(42_136, forKey: key)
    XCTAssertEqual(launch().page, .desktop)
    let flag = "afterHours.v1.solved"
    store.set(true, forKey: flag)
    let first = launch()
    XCTAssertEqual(first.page, .desktop)
    first.open(.root)
    first.finish()
    XCTAssertEqual(first.page, .desktop)
    first.show(.installing)()
    await first.animate(reduced: true)
    XCTAssertEqual(first.page, .ready)
    XCTAssertEqual(launch().page, .desktop)
    first.finish()
    XCTAssertEqual(first.page, .swarm)
    XCTAssertEqual(launch().page, .second)
    await first.animate(reduced: true)
    first.finish()
    first.open(.setup)
    XCTAssertEqual(first.page, .second)
    XCTAssertEqual(launch().page, .second)
    XCTAssertTrue(store.bool(forKey: flag))
    XCTAssertEqual(
      store.integer(forKey: key), 42_136
    )
  }

  func testCancelDuringInstall() async {
    let game = Station(
      preview: .installing, frozen: false
    )
    let task = Task {
      await game.animate(reduced: false)
    }
    task.cancel()
    await task.value
    game.close()
    XCTAssertEqual(game.page, .desktop)
    XCTAssertEqual(game.volume.level, 1)
  }

  func testCloseOtherInstallers() {
    let pages: [(ScreenID, ScreenID)] = [
      (.ready, .swarm), (.fitted, .scatter),
      (.loaded, .flurry), (.wired, .gale),
    ]
    for (ready, next) in pages {
      let game = Station(preview: ready)
      let level = game.volume.level
      game.close()
      XCTAssertEqual(game.page, next)
      game.finish()
      game.close()
      XCTAssertEqual(game.page, next)
      XCTAssertEqual(
        game.volume.level, level + 1
      )
    }
    let game = Station(preview: .dosed)
    game.close()
    XCTAssertTrue(game.volume.infected)
    game.finish()
    XCTAssertEqual(game.tabs.count, 9)
  }

  func testReadOnlyFiles() {
    let game = Station(preview: .archive)
    let disk = game.volume
    XCTAssertEqual(
      disk.children(of: .archive),
      [
        .picture, .original, .package,
        .solution,
      ]
    )
    game.open(.package)
    game.finish()
    XCTAssertEqual(game.page, .package)
    XCTAssertTrue(
      disk.children(of: .package).isEmpty
    )
    game.menu(.package)()
    game.delete()
    XCTAssertEqual(game.page, .denied)
    game.back()
    XCTAssertEqual(game.page, .package)
    game.close()
    XCTAssertEqual(game.page, .archive)
    game.close()
    XCTAssertEqual(game.page, .second)
    let empty = Volume(level: 1)
    XCTAssertTrue(
      empty.children(of: .archive).isEmpty
    )
  }

  func testPreviewIgnoresSave() {
    let launch = AppLaunch(
      arguments: [
        "-uiTesting", "-showScreen", "note",
      ],
      defaults: .standard
    )
    XCTAssertTrue(launch.isUITesting)
    XCTAssertFalse(launch.jumpable)
    XCTAssertEqual(launch.screen, .note)
    XCTAssertEqual(
      launch.station.page, .note
    )
  }

  /// A jump opens the game as a launch on
  /// that screen does: held still, no save.
  func testScreenJumps() {
    let launch = AppLaunch(
      arguments: [
        "-uiTesting", "-screenJumps",
      ],
      defaults: .standard
    )
    XCTAssertTrue(launch.jumpable)
    XCTAssertEqual(launch.screen, .desktop)
    XCTAssertFalse(launch.station.frozen)
    let jumped = AppLaunch.reset(for: .facts)
    XCTAssertTrue(jumped.frozen)
    XCTAssertEqual(jumped.page, .rename)
  }
}
