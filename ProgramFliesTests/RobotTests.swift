@testable import ProgramFlies
import XCTest

/// 006 and 007: the robot by the clock,
/// the key at the end of the license, and
/// Notepad's own page.
@MainActor
final class RobotTests: XCTestCase {
  /// A save that has reached 006.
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
    store.set(
      true, forKey: "desktop.update.v1"
    )
    return store
  }

  func testKeys() {
    let good = [
      "FL1ES-4TE7H-3K3YL-4B3L0-FFTH3",
      " fl1es 4te7h 3k3yl 4b3l0 ffth3\n",
      "FLIES4TE7H3K3YL4B3LOFFTH3",
      "XFL1ES-4TE7H-3K3YL-4B3L0-FFTH3",
    ]
    for code in good {
      XCTAssertTrue(
        Volume.opens(code), code
      )
    }
    for code in ["", "FL1ES", "FLIES!"] {
      XCTAssertFalse(
        Volume.opens(code), code
      )
    }
  }

  func testUnlocking() async throws {
    let store = try sixth()
    let game = Station(store: store)
    XCTAssertEqual(game.page, .sixth)
    XCTAssertTrue(game.volume.staffed)
    game.enter()
    XCTAssertEqual(game.page, .sixth)
    game.open(.helper)
    XCTAssertEqual(game.page, .sixth)
    game.open(.robot)
    XCTAssertEqual(game.page, .robot)
    game.code = "FLY"
    game.enter()
    XCTAssertEqual(game.page, .wrong)
    XCTAssertEqual(game.code, "FLY")
    game.open(.deed)
    XCTAssertEqual(game.page, .deed)
    XCTAssertFalse(game.editing)
    game.back()
    XCTAssertEqual(game.page, .root)
    game.open(.robot)
    game.code = Volume.key
    game.enter()
    XCTAssertEqual(game.page, .helper)
    XCTAssertEqual(game.code, "")
    let next = Station(store: store)
    XCTAssertEqual(next.page, .sixth)
    next.open(.robot)
    XCTAssertEqual(next.page, .helper)
    next.open(.wiring)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .wired)
    next.finish()
    XCTAssertEqual(next.page, .gale)
    await next.animate(reduced: true)
    XCTAssertEqual(next.page, .seventh)
    let last = Station(store: store)
    XCTAssertEqual(last.page, .seventh)
    last.open(.robot)
    XCTAssertEqual(last.page, .chat)
    last.open(.finale)
    XCTAssertTrue(last.editing)
    XCTAssertTrue(
      last.text.hasPrefix("The flies found")
    )
    last.ask()
    last.restart()
    XCTAssertFalse(
      Station(store: store)
        .volume.unlocked
    )
  }

  /// A balloon until something opens, a
  /// dot until the robot does, and a new
  /// balloon on the next level.
  func testNotice() async throws {
    let game = try Station(store: sixth())
    XCTAssertEqual(game.notice, .balloon)
    game.close()
    XCTAssertEqual(game.notice, .balloon)
    game.open(.mess)
    XCTAssertEqual(game.notice, .dot)
    game.close()
    XCTAssertEqual(game.notice, .dot)
    game.open(.robot)
    XCTAssertEqual(game.notice, .quiet)
    game.code = Volume.key
    game.enter()
    game.open(.wiring)
    await game.animate(reduced: true)
    game.finish()
    XCTAssertEqual(game.notice, .quiet)
    await game.animate(reduced: true)
    XCTAssertEqual(game.notice, .balloon)
    let menu = Station(preview: .mess)
    XCTAssertEqual(menu.notice, .dot)
  }

  /// Each level brings its own README.
  func testReadme() throws {
    let store = try sixth()
    store.set(
      true, forKey: "desktop.unlocked.v1"
    )
    let game = Station(store: store)
    game.open(.mess)
    game.text = "Mine"
    game.save()
    XCTAssertEqual(
      Station(store: store).volume.readme,
      "Mine"
    )
    game.open(.wired)
    game.finish()
    XCTAssertNil(
      Station(store: store).volume.readme
    )
  }

  /// Notepad's page is blank until it is
  /// saved. Then it is a file in C:\.
  func testNotes() throws {
    let store = try sixth()
    let game = Station(store: store)
    game.launch(.notes)()
    XCTAssertTrue(game.editing)
    XCTAssertEqual(game.text, "")
    XCTAssertTrue(game.idle)
    XCTAssertNil(
      game.volume.parent(of: .notes)
    )
    game.text = "Clue"
    game.ask()
    game.back()
    XCTAssertEqual(game.text, "Clue")
    game.open(.mess)
    XCTAssertTrue(
      game.text.hasPrefix("The robot")
    )
    game.launch(.notes)()
    game.text = "Clue"
    game.save()
    XCTAssertTrue(game.saved)
    XCTAssertNil(game.volume.readme)
    let disk = Station(store: store).volume
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .loft, .deed, .notes]
    )
    XCTAssertEqual(
      disk.parent(of: .notes), .root
    )
    XCTAssertEqual(
      disk.size(of: .notes), 4
    )
  }

  func testNotesFile() throws {
    let store = try sixth()
    store.set(
      "Clue", forKey: "desktop.notes.v1"
    )
    let next = Station(store: store)
    next.open(.notes)
    XCTAssertEqual(next.text, "Clue")
    next.text = "More"
    next.discard(.notes)()
    XCTAssertEqual(next.page, .busy)
    next.back()
    XCTAssertEqual(next.page, .notes)
    XCTAssertEqual(next.text, "More")
    next.inspect(.notes)()
    XCTAssertTrue(next.locked)
    XCTAssertFalse(next.shut)
    next.rename()
    XCTAssertEqual(next.text, "More")
    next.ask()
    next.restart()
    XCTAssertNil(
      Station(store: store).volume.notes
    )
    let blank = Station(preview: .blank)
    XCTAssertEqual(blank.page, .notes)
    XCTAssertEqual(blank.text, "")
    let full = Station(preview: .notes)
    XCTAssertEqual(full.text, Volume.buzz)
  }

  func testHistory() {
    let disk = Volume(level: 7)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .mound, .deed]
    )
    XCTAssertEqual(
      disk.children(of: .mound).last, .attic
    )
    XCTAssertEqual(
      disk.children(of: .attic),
      [.leaves, .smudge, .quad, .answer]
    )
    XCTAssertEqual(
      disk.children(of: .quad)
        .map(disk.name(of:)),
      disk.children(of: .programs)
        .filter { !$0.installedFolder }
        .map(disk.name(of:))
    )
    XCTAssertEqual(
      disk.name(of: .deed), "LICENSE.TXT"
    )
    let pages = [
      ScreenID.mound, .attic, .quad,
    ]
    XCTAssertEqual(
      pages.map(disk.path(of:)),
      [
        "C:\\History", "C:\\History\\006",
        "C:\\History\\006\\Program Files",
      ]
    )
    XCTAssertEqual(
      pages.map(disk.parent(of:)),
      [.root, .mound, .attic]
    )
    XCTAssertTrue(ScreenID.attic.sealed)
    XCTAssertEqual(
      ScreenID.leaves.kind, "Bitmap Image"
    )
  }
}
