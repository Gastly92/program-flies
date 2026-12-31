@testable import ProgramFlies
import XCTest

/// 009: the folder the robot is in, and
/// the box that lets him out.
@MainActor
final class QuarantineTests: XCTestCase {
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

  /// Unticking Quarantined does nothing
  /// until OK: closing the window, or
  /// ticking it again, leaves him there.
  func testWaitsForOK() {
    let game = Station(preview: .studio)
    game.open(.quarantine)
    game.open(.robotExe)
    game.study()
    game.pardon()
    XCTAssertEqual(game.page, .dossier)
    XCTAssertTrue(game.volume.captive)
    game.close()
    XCTAssertTrue(game.volume.captive)
    game.open(.robotExe)
    game.study()
    XCTAssertFalse(game.pardoned)
    game.pardon()
    game.pardon()
    game.release()
    XCTAssertEqual(game.page, .quarantine)
    XCTAssertTrue(game.volume.captive)
    let box = Station(preview: .parole)
    XCTAssertEqual(box.page, .dossier)
    XCTAssertTrue(box.pardoned)
  }
}
