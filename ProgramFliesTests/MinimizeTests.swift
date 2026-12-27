@testable import ProgramFlies
import XCTest

/// Minimizing, the taskbar's offer, and
/// a window for each file.
@MainActor
final class MinimizeTests: XCTestCase {
  /// A tap on a taskbar button offers
  /// Minimize and Close, and Restore or
  /// Bring forward for a window that is
  /// not in front.
  func testMinimizing() {
    let game = Station(preview: .stow)
    XCTAssertEqual(game.offered, .trash)
    XCTAssertEqual(
      game.lift(.trash), "Restore"
    )
    XCTAssertNil(game.lift(.root))
    game.offer(.trash)()
    XCTAssertNil(game.offered)
    game.open(.game)
    XCTAssertEqual(
      game.lift(.root), "Bring forward"
    )
    XCTAssertNil(game.lift(.game))
    game.offer(.root)()
    game.toggle()
    XCTAssertNil(game.offered)
    game.offer(.root)()
    XCTAssertFalse(game.started)
    game.focus(.trash)()
    XCTAssertEqual(game.page, .trash)
    XCTAssertFalse(game.folded(.trash))
    game.stow()
    XCTAssertEqual(game.page, .game)
    game.ask()
    game.fold(.game)()
    XCTAssertEqual(game.page, .root)
    XCTAssertEqual(game.panes.count, 3)
    game.fold(.root)()
    game.fold(.root)()
    game.fold(.deed)()
    XCTAssertEqual(game.page, .fifth)
    XCTAssertTrue(game.sheets.isEmpty)
    game.open(.game)
    XCTAssertEqual(game.front, .game)
    XCTAssertFalse(game.folded(.game))
    game.open(.pending)
    game.back()
    XCTAssertEqual(game.page, .game)
    XCTAssertEqual(game.tabs.count, 3)
  }

  /// Close, from the taskbar, is the
  /// window's own Close.
  func testShutting() {
    let game = Station(preview: .pile)
    game.shut(.maze)()
    XCTAssertEqual(game.page, .maze)
    game.shut(.fine)()
    XCTAssertEqual(game.page, .fine)
    game.shut(.doubt)()
    XCTAssertEqual(game.page, .surely)
    game.shut(.doubt)()
    XCTAssertEqual(game.page, .surely)
    game.fold(.doubt)()
    game.shut(.nag)()
    game.shut(.stuck)()
    XCTAssertEqual(game.tabs.count, 4)
    XCTAssertTrue(game.folded(.doubt))
  }

  /// Closing a window from the taskbar
  /// takes an open dialog with it, so OK
  /// cannot bring the window back.
  func testClosingUnderDialog() {
    let game = Station(preview: .fifth)
    game.update()
    XCTAssertEqual(game.page, .hectic)
    game.shut(.trash)()
    XCTAssertEqual(game.page, .root)
    XCTAssertEqual(game.tabs, [.root])
    game.update()
    game.shut(.root)()
    XCTAssertEqual(game.page, .fifth)
    XCTAssertTrue(game.panes.isEmpty)
    game.update()
    XCTAssertEqual(game.page, .halting)
  }

  /// Each file has a window of its own.
  /// Deleting one closes only that.
  func testWindowsStay() {
    let game = Station(preview: .start)
    game.open(.closing)
    game.open(.root)
    game.open(.junk)
    XCTAssertEqual(
      game.tabs, [.closing, .root, .junk]
    )
    game.discard(.junk)()
    game.purge()
    XCTAssertEqual(game.page, .root)
    XCTAssertEqual(
      game.tabs, [.closing, .root]
    )
  }

  /// Notepad keeps what is typed while
  /// its window is open, also behind
  /// another. A README cannot change.
  func testTypedStays() {
    let game = Station(preview: .mess)
    XCTAssertFalse(game.editing)
    game.launch(.notes)()
    XCTAssertEqual(game.text, "")
    game.text = "Two"
    game.focus(.mess)()
    XCTAssertEqual(game.text, "")
    game.typing(.notes).wrappedValue += "!"
    game.close()
    XCTAssertEqual(game.text, "Two!")
    XCTAssertFalse(game.saved)
    game.close()
    game.launch(.notes)()
    XCTAssertTrue(game.saved)
  }

  /// The disk adds up: its files, the
  /// desktop's, the Recycle Bin's and
  /// the installed programs.
  func testDiskAddsUp() {
    let first = Volume(level: 1)
    XCTAssertTrue(first.installs.isEmpty)
    XCTAssertEqual(
      first.size(of: .drive), 1_213_989
    )
    var disk = Volume(
      level: 3,
      folder: Volume.renamed,
      cleared: true
    )
    let before = disk.free
    disk.level = 4
    disk.restored = true
    let grown = disk.size(of: .vault)
      + disk.size(of: .sweeper)
      - disk.size(of: .closing)
      + disk.size(of: .tidy)
      - disk.size(of: .bin)
    XCTAssertEqual(
      before - disk.free,
      Volume.need + grown
    )
    var late = Volume(
      level: 7,
      folder: Volume.renamed,
      restored: true
    )
    let used = late.size(of: .drive)
    late.infected = true
    XCTAssertEqual(
      late.size(of: .drive) - used,
      3_000_000 - 666_666
    )
    late.notes = "Mine"
    XCTAssertEqual(late.size(of: .notes), 4)
    XCTAssertEqual(
      late.size(of: .drive) + late.free,
      Volume.capacity
    )
  }
}
