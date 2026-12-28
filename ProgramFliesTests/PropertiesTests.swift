@testable import ProgramFlies
import XCTest

/// What Properties shows, and that it
/// opens on every level.
@MainActor
final class PropertiesTests: XCTestCase {
  func testFirstLevel() {
    let game = Station(preview: .desktop)
    game.menu(.note)()
    game.edit()
    XCTAssertEqual(game.page, .rename)
    XCTAssertTrue(game.locked)
    XCTAssertEqual(game.draft, "README.TXT")
    game.rename()
    XCTAssertEqual(game.page, .desktop)
    game.menu(.setup)()
    game.edit()
    XCTAssertEqual(game.page, .rename)
    game.back()
    XCTAssertEqual(game.page, .desktop)
  }

  func testSizesAndKinds() {
    let disk = Volume(
      level: 3, jarred: true
    )
    let sizes: [ScreenID: Int] = [
      .upgrade: 368_640,
      .closing: 82,
      .root: 512,
      .pest: 6,
      .jar: 6,
      .programs: 1_884_160,
    ]
    for (item, size) in sizes {
      XCTAssertEqual(
        disk.size(of: item),
        size,
        item.rawValue
      )
    }
    XCTAssertEqual(
      disk.share(of: .upgrade),
      0.0055,
      accuracy: 0.0001
    )
    XCTAssertEqual(
      disk.share(of: .pest),
      0,
      accuracy: 0.0001
    )
    let kinds: [ScreenID: String] = [
      .memo: "Text Document",
      .temp: "File Folder",
      .pest: "Application",
      .root: "Shortcut",
      .jar: "Jar",
      .programs: "File Folder",
    ]
    for (item, kind) in kinds {
      XCTAssertEqual(item.kind, kind)
    }
  }
}
