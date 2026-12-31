@testable import ProgramFlies
import XCTest

@MainActor
final class InstallFolderTests: XCTestCase {
  private let folders: [ScreenID] = [
    .explorerDir, .taskbarDir, .recycleDir,
    .sweeperDir, .notepadDir, .robotDir,
  ]

  /// Folders as File Explorer lists them.
  private func sorted(
    _ dirs: [ScreenID]
  ) -> [ScreenID] {
    let order: [ScreenID] = [
      .explorerDir, .sweeperDir,
      .notepadDir, .recycleDir, .robotDir,
      .taskbarDir, .antivirusDir,
    ]
    return order.filter(dirs.contains)
  }

  func testEveryLevel() {
    for level in 1...8 {
      var disk = Volume(
        level: level, folder: Volume.renamed
      )
      let earned = Array(
        folders.prefix(level - 1)
      )
      XCTAssertEqual(
        disk.children(of: .programs)
          .filter(\.installedFolder),
        sorted(earned)
      )
      for folder in folders {
        check(
          folder,
          on: disk,
          earned: earned.contains(folder)
        )
      }
      check(
        .antivirusDir,
        on: disk,
        earned: false
      )
      disk.infected = level > 6
      check(
        .antivirusDir,
        on: disk,
        earned: level > 6
      )
    }
  }

  private func check(
    _ folder: ScreenID,
    on disk: Volume,
    earned: Bool
  ) {
    let file = folder.install?.file
    guard let file else {
      XCTFail("Missing executable")
      return
    }
    XCTAssertEqual(
      disk.children(of: .programs)
        .contains(folder),
      earned
    )
    XCTAssertEqual(
      disk.contains(folder), earned
    )
    XCTAssertEqual(
      disk.contains(file), earned
    )
    XCTAssertEqual(
      disk.children(of: folder),
      earned ? [file] : []
    )
    XCTAssertEqual(
      disk.parent(of: folder),
      earned ? .programs : nil
    )
    XCTAssertEqual(
      disk.parent(of: file),
      earned ? folder : nil
    )
    XCTAssertEqual(folder.taps, 1)
    XCTAssertEqual(file.taps, 2)
    XCTAssertEqual(
      folder.kind, "File Folder"
    )
    XCTAssertEqual(file.kind, "Application")
    let bytes = folder.install?.bytes ?? 0
    XCTAssertEqual(
      disk.size(of: file), earned ? bytes : 0
    )
    XCTAssertEqual(
      disk.size(of: folder),
      disk.size(of: file)
    )
  }

  func testPathsAndLaunching() {
    let game = Station(preview: .eighth)
    let entries: [(ScreenID, ScreenID)] = [
      (.explorerExe, .explorerExe),
      (.taskbarExe, .taskbarExe),
      (.recycleExe, .trash),
      (.sweeperExe, .game),
      (.notepadExe, .notes),
      (.robotExe, .skeptic),
      (.antivirusExe, .antivirusExe),
    ]
    for (file, app) in entries {
      game.open(file)
      XCTAssertEqual(game.page, app)
      XCTAssertEqual(game.volume.level, 8)
    }
    XCTAssertEqual(
      game.volume.children(of: .programs),
      sorted(folders + [.antivirusDir])
    )
    game.open(.explorerExe)
    game.back()
    XCTAssertEqual(game.page, .explorerDir)
    game.open(.taskbarExe)
    game.back()
    XCTAssertEqual(game.page, .taskbarDir)
    game.open(.antivirusExe)
    game.close()
    XCTAssertEqual(game.page, .taskbarDir)
    game.open(.recycleDir)
    XCTAssertEqual(game.page, .recycleDir)
    game.inspect(.recycleDir)()
    XCTAssertEqual(game.draft, "Recycle Bin")
    XCTAssertTrue(game.locked)
    XCTAssertTrue(game.shut)
    game.rename()
    game.volume.folder = "program files"
    XCTAssertEqual(
      game.volume.path(of: .recycleDir),
      "C:\\program files\\Recycle Bin"
    )
    game.open(.programs)
    XCTAssertEqual(game.page, .programs)
    let early = Station(preview: .second)
    for (file, _) in entries.dropFirst() {
      early.open(file)
      XCTAssertEqual(early.page, .second)
    }
  }

  func testExistingSaves() throws {
    let name = "ExistingInstallSaves"
    let store = try XCTUnwrap(
      UserDefaults(suiteName: name)
    )
    store.removePersistentDomain(
      forName: name
    )
    defer {
      store.removePersistentDomain(
        forName: name
      )
    }
    let keys = [
      Ledger.receipt, Ledger.taskbar,
      Ledger.bin, Ledger.sweeper,
      Ledger.update, Ledger.robot,
      Ledger.infected,
    ]
    for (index, key) in keys.enumerated() {
      store.set(true, forKey: key)
      let disk = Ledger.load(store)
      let dirs = disk.children(of: .programs)
        .filter(\.installedFolder)
      let wanted = folders + [.antivirusDir]
      XCTAssertEqual(
        dirs,
        sorted(
          Array(wanted.prefix(index + 1))
        )
      )
    }
    store.set(true, forKey: Ledger.cured)
    XCTAssertEqual(
      Ledger.load(store).installs.count, 7
    )
  }

  func testReceiptsAndCancellation() throws {
    let name = "InstallFolderTests"
    let store = try XCTUnwrap(
      UserDefaults(suiteName: name)
    )
    store.removePersistentDomain(
      forName: name
    )
    defer {
      store.removePersistentDomain(
        forName: name
      )
    }
    store.set(true, forKey: Ledger.receipt)
    store.set(true, forKey: Ledger.taskbar)
    store.set(true, forKey: Ledger.junk)
    store.set(
      Volume.renamed, forKey: Ledger.label
    )
    let game = Station(store: store)
    game.open(.bin)
    game.open(.binning)
    game.close()
    XCTAssertFalse(
      game.volume.contains(.recycleDir)
    )
    XCTAssertFalse(
      Ledger.load(store)
        .contains(.recycleDir)
    )
    game.open(.binned)
    game.finish()
    game.finish()
    let disk = Ledger.load(store)
    XCTAssertEqual(disk.level, 4)
    XCTAssertEqual(
      disk.children(of: .recycleDir),
      [.recycleExe]
    )
    game.ask()
    game.open(.reset)
    game.open(.erase)
    game.restart()
    XCTAssertTrue(
      Ledger.load(store).installs.isEmpty
    )
  }
}
