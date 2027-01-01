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

  /// The flies take a set time, however
  /// late a frame is.
  func testLevelChange() {
    XCTAssertEqual(
      [-1, 0, 0.25, 0.5, 1, 9].map(
        Station.flown
      ),
      [0, 0, 8, 16, 32, 32]
    )
    let start = Date(
      timeIntervalSinceReferenceDate: 0
    )
    let still = Station(preview: .lull)
    XCTAssertEqual(still.flight(start), 12)
    let game = Station(
      preview: .lull, frozen: false
    )
    let steps = [0, 0, 0, 0.5, 2].map {
      game.flight(
        start.addingTimeInterval($0)
      )
    }
    XCTAssertEqual(steps, [0, 0, 0, 16, 32])
  }

  /// A level begins when its change has
  /// been drawn to the end, though the
  /// first frames took 0.75 s. The game is
  /// not drawn again meanwhile.
  func testSlowStart() async {
    let game = Station(
      preview: .drift, frozen: false
    )
    game.step = 0
    let task = Task {
      await game.animate(reduced: false)
    }
    let start = Date(
      timeIntervalSinceReferenceDate: 0
    )
    for late in [0, 0.5, 0.75] {
      _ = game.timer.time(
        start.addingTimeInterval(late)
      )
    }
    // Longer than a change that starts at
    // once.
    try? await Task.sleep(for: .seconds(1.3))
    XCTAssertEqual(game.page, .drift)
    _ = game.timer.time(
      start.addingTimeInterval(1.7)
    )
    try? await Task.sleep(
      for: .milliseconds(100)
    )
    XCTAssertEqual(game.page, .drift)
    XCTAssertEqual(game.step, 0)
    _ = game.timer.time(
      start.addingTimeInterval(1.8)
    )
    await task.value
    XCTAssertEqual(game.page, .ninth)
    XCTAssertEqual(game.timer.passed, 0)
  }

  /// A change that is left stays where it
  /// was, and one that is never drawn does
  /// not hold up the game.
  func testUndrawnChange() async {
    let game = Station(
      preview: .lull, frozen: false
    )
    let task = Task {
      await game.animate(reduced: false)
    }
    try? await Task.sleep(
      for: .milliseconds(100)
    )
    task.cancel()
    await task.value
    XCTAssertEqual(game.page, .lull)
    await game.animate(reduced: false)
    XCTAssertEqual(game.page, .tenth)
  }

  /// The first frames do not count, so a
  /// slow one costs nothing.
  func testPace() {
    var pace = Pace()
    let start = Date(
      timeIntervalSinceReferenceDate: 0
    )
    let times = [0, 0.5, 0.75, 1, 2].map {
      pace.time(start.addingTimeInterval($0))
    }
    XCTAssertEqual(
      times, [0, 0, 0, 0.25, 1.25]
    )
  }

  /// Every installer but the robot's
  /// keeps the height of its first page.
  func testOpeners() {
    let pages: [(ScreenID, ScreenID)] = [
      (.setup, .installing),
      (.upgrade, .fitting),
      (.bin, .binning), (.sweeper, .loading),
      (.quack, .dosing), (.easel, .priming),
      (.snooze, .dozing),
    ]
    for (first, next) in pages {
      XCTAssertEqual(first.opener, first)
      XCTAssertEqual(next.opener, first)
      XCTAssertEqual(
        next.sequel?.opener, first
      )
    }
    XCTAssertNil(ScreenID.wiring.opener)
    XCTAssertNil(ScreenID.wired.opener)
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
    let game = Station(
      preview: .explorerDir
    )
    let disk = game.volume
    XCTAssertEqual(
      disk.children(of: .explorerDir),
      [.explorerExe]
    )
    game.finish()
    XCTAssertEqual(game.page, .explorerDir)
    game.inspect(.explorerDir)()
    XCTAssertTrue(game.locked)
    XCTAssertTrue(game.shut)
    game.delete()
    XCTAssertEqual(game.page, .denied)
    game.back()
    XCTAssertEqual(game.page, .explorerDir)
    game.close()
    XCTAssertEqual(game.page, .second)
    let empty = Volume(level: 1)
    XCTAssertTrue(
      empty.children(of: .explorerDir)
        .isEmpty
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
