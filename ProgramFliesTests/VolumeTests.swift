@testable import ProgramFlies
import XCTest

final class VolumeTests: XCTestCase {
  func testEveryPageBelongsSomewhere() {
    for page in ScreenID.allCases {
      let disk = Volume(showing: page)
      XCTAssertTrue(
        disk.contains(page), page.rawValue
      )
      if page.installedFile {
        XCTAssertTrue(
          disk.contains(disk.route(page))
        )
      } else {
        XCTAssertEqual(
          disk.route(page), page
        )
      }
    }
    let levels = (1...9).map {
      Volume(level: $0)
    }
    XCTAssertEqual(
      levels.map(\.home),
      [
        .desktop, .second, .third, .fourth,
        .fifth, .sixth, .seventh, .eighth,
        .ninth,
      ]
    )
    XCTAssertEqual(
      levels.map(\.title),
      [
        "Level 001", "Level 002",
        "Level 003", "Level 004",
        "Level 005", "Level 006",
        "Level 007", "Level 008",
        "Level 009",
      ]
    )
    XCTAssertEqual(
      levels.map(\.icons),
      [
        [.note, .setup],
        [.memo, .root, .upgrade],
        [.closing, .bin], [.tidy, .trash],
        [.pending], [.mess],
        [.finale, .quack],
        [.tardy, .easel], [.epilogue],
      ]
    )
  }

  func testRestoredToTheDesktop() {
    let restored = Volume(
      level: 4, restored: true
    )
    XCTAssertEqual(
      restored.icons,
      [.tidy, .trash, .sweeper]
    )
    XCTAssertEqual(
      restored.route(.sweeper), .sweeper
    )
  }

  func testOnlyTheRightNameRuns() {
    let names = [
      "Program Files", "PROGRAM FILES",
      "program files",
    ]
    for name in names {
      let disk = Volume(
        level: 2, folder: name
      )
      XCTAssertTrue(disk.fixed, name)
      XCTAssertEqual(
        disk.route(.upgrade), .upgrade
      )
      XCTAssertFalse(disk.contains(.fault))
    }
    let wrong = [
      "Program Flies", "ProgramFiles",
      "Program Files 2", "Files",
    ]
    for name in wrong {
      let disk = Volume(
        level: 2, folder: name
      )
      XCTAssertFalse(disk.fixed, name)
      XCTAssertEqual(
        disk.route(.upgrade), .fault
      )
      XCTAssertFalse(disk.contains(.fitted))
    }
    let long = String(
      repeating: "a", count: 40
    )
    XCTAssertEqual(
      Volume.clean(" \(long)\n").count, 32
    )
  }

  func testFolders() {
    let disk = Volume(level: 2)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .history]
    )
    XCTAssertEqual(
      disk.children(of: .programs),
      [.explorerDir]
    )
    XCTAssertEqual(
      disk.children(of: .history),
      [.archive]
    )
    XCTAssertTrue(
      disk.children(of: .annals).isEmpty
    )
    let paths = [
      ScreenID.root, .programs, .history,
      .archive, .annals,
    ]
    XCTAssertEqual(
      paths.map(disk.path(of:)),
      [
        "C:\\", "C:\\Program Flies",
        "C:\\History", "C:\\History\\001",
        "C:\\History\\002",
      ]
    )
    XCTAssertEqual(
      paths.map(disk.parent(of:)),
      [
        nil, .root, .root, .history,
        .history,
      ]
    )
    XCTAssertNil(disk.parent(of: .upgrade))
    XCTAssertEqual(
      disk.parent(of: .dusk), .annals
    )
    XCTAssertEqual(
      disk.parent(of: .solution), .archive
    )
  }

  func testNamesStayLiteral() {
    let disk = Volume(
      level: 2, folder: "Anything"
    )
    XCTAssertNil(disk.name(of: .root))
    XCTAssertEqual(
      disk.name(of: .programs), "Anything"
    )
    XCTAssertEqual(
      Volume.missing,
      "C:\\Program Files"
    )
    let names = [
      ScreenID.history, .archive, .annals,
      .note, .dusk, .setup, .upgrade,
      .outcome,
    ]
    XCTAssertEqual(
      names.map(disk.name(of:)),
      [
        "History", "001", "002",
        "README.TXT", "WALLPAPER.BMP",
        "SETUP.EXE", "TASKBAR.EXE",
        "SOLUTION.TXT",
      ]
    )
    XCTAssertEqual(
      names.map(\.sealed),
      [
        false, true, true, false, false,
        false, false, false,
      ]
    )
  }

  func testTapsAndSequels() {
    let programs: [ScreenID] = [
      .setup, .root, .upgrade, .bin,
      .sweeper, .game, .quack, .easel,
    ]
    for page in ScreenID.allCases {
      let twice = programs.contains(page)
        || page.installedFile
      XCTAssertEqual(
        page.taps, twice ? 2 : 1
      )
    }
    XCTAssertEqual(
      ScreenID.fitting.sequel, .fitted
    )
    XCTAssertEqual(
      ScreenID.scatter.sequel, .third
    )
    XCTAssertNil(ScreenID.third.sequel)
    let dialogs = ScreenID.allCases
      .filter(\.modal)
    XCTAssertEqual(
      dialogs,
      [
        .menu, .rename, .denied, .confirm,
        .hectic, .busy, .reset,
      ]
    )
    var disk = Volume(level: 1)
    XCTAssertFalse(disk.infested)
    disk.level = 2
    XCTAssertTrue(disk.infested)
    XCTAssertEqual(
      disk.name(of: .pest), "FLY_001.EXE"
    )
    disk.jarred = true
    XCTAssertFalse(disk.infested)
    XCTAssertEqual(
      disk.children(of: .root),
      [.programs, .history, .jar]
    )
    XCTAssertEqual(
      disk.path(of: .jar), "C:\\FLY.JAR"
    )
    XCTAssertEqual(
      disk.name(of: .jar), "FLY.JAR"
    )
  }
}
