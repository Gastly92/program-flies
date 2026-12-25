@testable import ProgramFlies
import XCTest

/// The screen saver's flies, and 006 in
/// History.
@MainActor
final class DriftTests: XCTestCase {
  func testDrift() {
    let game = Station(
      preview: .screen, frozen: false
    )
    let first = Date(
      timeIntervalSinceReferenceDate: 0
    )
    let start = game.drift(
      0, first, still: false
    )
    XCTAssertEqual(start, .zero)
    for second in 1...40 {
      let now = first.addingTimeInterval(
        Double(second)
      )
      for index in 0..<9 {
        let spot = game.drift(
          index, now, still: false
        )
        XCTAssertTrue(
          (0...1).contains(spot.x)
        )
        XCTAssertTrue(
          (0...1).contains(spot.y)
        )
      }
      XCTAssertEqual(
        game.drift(1, now, still: true),
        game.drift(1, first, still: true)
      )
    }
  }

  func testHistory() {
    let disk = Volume(level: 7)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .mound]
    )
    XCTAssertEqual(
      disk.children(of: .mound).last, .attic
    )
    XCTAssertEqual(
      disk.children(of: .attic),
      [.leaves, .smudge, .quad, .answer]
    )
    let files = disk.children(of: .quad)
    XCTAssertEqual(
      files.map(disk.name(of:)),
      disk.children(of: .programs)
        .map(disk.name(of:))
    )
    XCTAssertEqual(
      disk.size(of: .quad),
      disk.size(of: .programs)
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
