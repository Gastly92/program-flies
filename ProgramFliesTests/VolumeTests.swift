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
    let levels = (1...11).map {
      Volume(level: $0)
    }
    XCTAssertEqual(
      levels.map(\.home),
      [
        .desktop, .second, .third, .fourth,
        .fifth, .sixth, .seventh, .eighth,
        .ninth, .tenth, .eleventh,
      ]
    )
    XCTAssertEqual(
      levels.map(\.title),
      [
        "Level 001", "Level 002",
        "Level 003", "Level 004",
        "Level 005", "Level 006",
        "Level 007", "Level 008",
        "Level 009", "Level 010",
        "Level 011",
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
        [.tardy, .easel],
        [.hush, .snooze], [.epilogue],
        [.coda],
      ]
    )
  }

  func testRestoredToTemp() {
    let restored = Volume(
      level: 4, restored: true
    )
    XCTAssertEqual(
      restored.icons, [.tidy, .trash]
    )
    XCTAssertEqual(
      restored.children(of: .temp),
      [.sweeper]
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
      disk.children(of: .root), [.programs]
    )
    XCTAssertEqual(
      disk.children(of: .programs),
      [.explorerDir]
    )
    XCTAssertTrue(
      disk.children(of: .temp).isEmpty
    )
    XCTAssertTrue(
      disk.children(of: .memo).isEmpty
    )
    let paths = [
      ScreenID.root, .programs,
      .explorerDir, .temp,
    ]
    XCTAssertEqual(
      paths.map(disk.path(of:)),
      [
        "C:\\", "C:\\Program Flies",
        "C:\\Program Flies\\File Explorer",
        "C:\\TEMP",
      ]
    )
    XCTAssertEqual(
      paths.map(disk.parent(of:)),
      [nil, .root, .programs, .root]
    )
    XCTAssertNil(disk.parent(of: .upgrade))
    XCTAssertEqual(
      disk.parent(of: .explorerExe),
      .explorerDir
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
      ScreenID.temp, .note, .setup,
      .upgrade, .explorerExe,
    ]
    XCTAssertEqual(
      names.map(disk.name(of:)),
      [
        "TEMP", "README.TXT", "SETUP.EXE",
        "TASKBAR.EXE", "EXPLORER.EXE",
      ]
    )
  }

  func testPastLevels() {
    var live = Volume(
      level: 9,
      folder: "program files",
      restored: true,
      infected: true,
      timed: true
    )
    live.fly = "Buzz"
    live.notes = "Clue"
    live.champion = true
    let third = live.past(3)
    XCTAssertTrue(third.cluttered)
    XCTAssertTrue(third.fixed)
    XCTAssertEqual(third.fly, "Buzz")
    XCTAssertEqual(third.notes, "Clue")
    XCTAssertEqual(
      third.children(of: .root),
      [.programs, .temp, .jar]
    )
    XCTAssertEqual(
      live.past(2).folder, Volume.original
    )
    XCTAssertTrue(live.past(4).binned)
    XCTAssertFalse(live.past(6).unlocked)
    XCTAssertFalse(live.past(7).infected)
    let eighth = live.past(8)
    XCTAssertTrue(eighth.infected)
    XCTAssertTrue(eighth.stopped)
    XCTAssertFalse(live.past(1).infested)
  }

  func testTapsAndSequels() {
    let programs: [ScreenID] = [
      .setup, .root, .upgrade, .bin,
      .sweeper, .game, .quack, .easel,
      .snooze, .gift, .cards,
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
        .hectic, .busy, .levels, .reset,
        .erase, .solved, .replay, .depart,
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
      [.programs, .jar]
    )
    XCTAssertEqual(
      disk.path(of: .jar), "C:\\FLY.JAR"
    )
    XCTAssertEqual(
      disk.name(of: .jar), "FLY.JAR"
    )
  }
}
