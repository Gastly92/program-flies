@testable import ProgramFlies
import XCTest

/// 007 and 008: the free antivirus, its
/// windows, the flies that carry three
/// off and what is left installed.
@MainActor
final class VirusTests: XCTestCase {
  /// A save that has reached 007.
  private func seventh() throws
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
      true, forKey: "desktop.robot.v1"
    )
    return store
  }

  private func infected() async throws
    -> (Station, UserDefaults) {
    let store = try seventh()
    let game = Station(store: store)
    XCTAssertEqual(
      game.volume.icons, [.finale, .quack]
    )
    XCTAssertEqual(
      game.motto, "FLIES. In MY computer."
    )
    game.open(.root)
    game.open(.robot)
    XCTAssertEqual(game.page, .chat)
    game.open(.quack)
    XCTAssertEqual(game.page, .quack)
    game.open(.dosing)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .dosed)
    game.finish()
    return (game, store)
  }

  func testOutbreak() async throws {
    let (game, store) = try await infected()
    XCTAssertTrue(game.volume.infected)
    XCTAssertEqual(game.page, .haul)
    XCTAssertEqual(game.cue, .haul)
    XCTAssertEqual(
      game.tabs.count, 10
    )
    XCTAssertEqual(game.tabs.first, .root)
    XCTAssertEqual(game.notice, .balloon)
    XCTAssertEqual(
      game.motto, "Virus detected."
    )
    XCTAssertEqual(
      game.volume.icons, [.finale]
    )
    game.open(.robot)
    XCTAssertEqual(game.page, .alarm)
    XCTAssertEqual(game.cue, .haul)
    await game.animate(reduced: false)
    XCTAssertEqual(game.step, 0)
    XCTAssertFalse(game.hauling)
    XCTAssertEqual(game.tabs.count, 8)
    XCTAssertEqual(game.notice, .balloon)
    XCTAssertEqual(
      game.motto,
      "They took three. I counted."
    )
    game.open(.robot)
    XCTAssertEqual(game.page, .tally)
    XCTAssertEqual(game.notice, .quiet)
    let next = Station(store: store)
    XCTAssertEqual(next.page, .nag)
    XCTAssertEqual(next.tabs.count, 6)
    XCTAssertTrue(next.volume.looted)
  }

  /// Each of the six closes its own way.
  func testClosing() async throws {
    let (game, store) = try await infected()
    await game.animate(reduced: true)
    game.leave(.root)
    XCTAssertEqual(game.page, .nag)
    game.close()
    XCTAssertEqual(game.page, .plea)
    game.close()
    XCTAssertEqual(game.page, .doubt)
    game.close()
    XCTAssertEqual(game.page, .surely)
    XCTAssertFalse(game.page.closable)
    game.open(.doubt)
    game.close()
    game.quit(.doubt)()
    XCTAssertEqual(game.page, .maze)
    XCTAssertTrue(
      game.pitch.hasPrefix("Congrat")
    )
    game.haggle()
    game.haggle()
    XCTAssertTrue(
      game.pitch.hasSuffix("$200.")
    )
    game.quit(.maze)()
    XCTAssertEqual(game.page, .fine)
    game.quit(.fine)()
    XCTAssertEqual(game.page, .stuck)
    XCTAssertEqual(game.volume.level, 7)
    game.offer(.stuck)()
    game.quit(.stuck)()
    XCTAssertEqual(game.page, .squall)
    XCTAssertEqual(game.volume.level, 8)
    XCTAssertEqual(game.panes.count, 0)
    await end(game, store)
  }

  /// 008, for now the end.
  private func end(
    _ game: Station, _ store: UserDefaults
  ) async {
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .eighth)
    XCTAssertEqual(
      game.motto, "It is still installed."
    )
    let next = Station(store: store)
    XCTAssertEqual(next.page, .eighth)
    XCTAssertEqual(
      next.volume.icons, [.epilogue]
    )
    next.open(.robot)
    XCTAssertEqual(next.page, .vigil)
    next.open(.epilogue)
    XCTAssertTrue(
      next.text.hasPrefix("The windows")
    )
    next.ask()
    next.restart()
    XCTAssertFalse(
      Station(store: store)
        .volume.infected
    )
  }

  /// Closing all six first only waits
  /// for the flies.
  func testEarly() async throws {
    let (game, _) = try await infected()
    for page in Volume.popups
    where !page.carried {
      game.leave(page.app)
    }
    XCTAssertEqual(game.volume.level, 7)
    XCTAssertTrue(game.hauling)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .squall)
    let lift = Station(
      preview: .loot, frozen: false
    )
    lift.step = 2
    let pane = try XCTUnwrap(lift.panes.last)
    XCTAssertEqual(
      lift.place(pane),
      CGSize(width: 6, height: -52)
    )
  }

  func testHistory() {
    let disk = Volume(level: 8)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .heap, .deed]
    )
    XCTAssertEqual(
      disk.children(of: .heap).last, .garret
    )
    XCTAssertEqual(
      disk.children(of: .garret)
        .map(disk.name(of:)),
      [
        "WALLPAPER.BMP", "README.TXT",
        "FREE_ANTIVIRUS.EXE",
        "Program Files", "SOLUTION.TXT",
      ]
    )
    XCTAssertEqual(
      disk.children(of: .quint)
        .map(disk.name(of:)),
      disk.children(of: .programs)
        .filter { !$0.installedFolder }
        .map(disk.name(of:))
    )
    let pages = [
      ScreenID.heap, .garret, .quint,
    ]
    XCTAssertEqual(
      pages.map(disk.path(of:)),
      [
        "C:\\History", "C:\\History\\007",
        "C:\\History\\007\\Program Files",
      ]
    )
    XCTAssertEqual(
      pages.map(disk.parent(of:)),
      [.root, .heap, .garret]
    )
    XCTAssertTrue(ScreenID.garret.sealed)
    XCTAssertEqual(
      ScreenID.dud.kind, "Application"
    )
    XCTAssertEqual(disk.title, "Level 008")
    XCTAssertEqual(ScreenID.quack.taps, 2)
  }
}
