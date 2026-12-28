@testable import ProgramFlies
import XCTest

/// C:\TEMP: the flies' file on 003, Fly
/// Sweeper's setup on 004, then nothing.
@MainActor
final class TempTests: XCTestCase {
  func testTemp() {
    var disk = Volume(
      level: 4, folder: "Program Files"
    )
    XCTAssertFalse(disk.cluttered)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .temp]
    )
    XCTAssertTrue(
      disk.children(of: .temp).isEmpty
    )
    XCTAssertEqual(
      disk.origin, "C:\\TEMP\\SWEEPER.EXE"
    )
    disk.restored = true
    XCTAssertEqual(
      disk.children(of: .temp), [.sweeper]
    )
    XCTAssertEqual(
      disk.size(of: .temp), 184_320
    )
    XCTAssertEqual(
      disk.path(of: .temp), "C:\\TEMP"
    )
    XCTAssertEqual(
      disk.parent(of: .temp), .root
    )
    XCTAssertEqual(
      disk.parent(of: .junk), .temp
    )
    XCTAssertEqual(
      disk.name(of: .temp), "TEMP"
    )
    disk.level = 5
    XCTAssertEqual(disk.size(of: .temp), 0)
    XCTAssertEqual(
      disk.name(of: .bin), "RECYCLE.EXE"
    )
    XCTAssertNil(disk.name(of: .trash))
    let ask = Station(preview: .confirm)
    XCTAssertEqual(ask.item, .junk)
    ask.purge()
    XCTAssertEqual(ask.page, .temp)
    let whole = Station(preview: .drive)
    XCTAssertEqual(whole.item, .drive)
    XCTAssertEqual(whole.volume.level, 3)
    let back = Station(preview: .found)
    XCTAssertEqual(back.page, .temp)
    XCTAssertEqual(back.volume.level, 4)
  }
}
