@testable import ProgramFlies
import XCTest

/// 010: the present on 001, and 011,
/// where Solitaire is and the menu has
/// its games in a group.
@MainActor
final class GiftTests: XCTestCase {
  /// The wizard is no help, here or
  /// there, and the present is only on
  /// 001.
  func testPresent() throws {
    let store = try gala()
    let game = Station(store: store)
    XCTAssertEqual(game.page, .tenth)
    XCTAssertEqual(
      game.volume.icons, [.epilogue]
    )
    XCTAssertEqual(
      game.volume.size(of: .epilogue), 70
    )
    game.launch(.mage)()
    XCTAssertEqual(game.page, .hazy)
    game.ask()
    game.visit(2)()
    XCTAssertEqual(
      game.volume.icons, [.memo]
    )
    XCTAssertFalse(game.volume.gifted)
    game.ask()
    game.visit(1)()
    XCTAssertEqual(game.page, .desktop)
    XCTAssertTrue(game.volume.gifted)
    XCTAssertEqual(
      game.volume.icons, [.note, .gift]
    )
    XCTAssertEqual(
      game.volume.name(of: .gift),
      "SOLITAIRE.EXE"
    )
    XCTAssertEqual(
      game.symbol(.gift), "Gift"
    )
    XCTAssertEqual(
      game.volume.size(of: .gift), 225_280
    )
    game.launch(.mage)()
    XCTAssertEqual(game.page, .vague)
    XCTAssertFalse(
      game.volume.contains(.hazy)
    )
    let early = Station(preview: .ninth)
    early.launch(.mage)()
    XCTAssertEqual(early.page, .tock)
    XCTAssertEqual(
      Station(preview: .present).page,
      .desktop
    )
  }

  /// Its setup ends the level from 001,
  /// and 011 shows on its own desktop.
  func testInstalled() async throws {
    let store = try gala()
    let game = Station(store: store)
    game.ask()
    game.visit(1)()
    game.open(.gift)
    XCTAssertEqual(game.page, .gift)
    XCTAssertEqual(ScreenID.gift.taps, 2)
    game.open(.dealing)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .dealt)
    game.finish()
    XCTAssertEqual(game.page, .party)
    XCTAssertEqual(game.left, 1)
    await game.animate(reduced: true)
    XCTAssertEqual(game.page, .eleventh)
    let disk = game.volume
    XCTAssertEqual(disk.level, 11)
    XCTAssertNil(disk.away)
    XCTAssertEqual(disk.title, "Level 011")
    XCTAssertEqual(disk.icons, [.coda])
    XCTAssertEqual(disk.size(of: .coda), 77)
    XCTAssertEqual(
      disk.name(of: .coda), "README.TXT"
    )
    XCTAssertEqual(
      disk.name(of: .solitaireExe),
      "SOLITAIRE.EXE"
    )
    XCTAssertTrue(
      disk.children(of: .programs)
        .contains(.solitaireDir)
    )
    game.launch(.mage)()
    XCTAssertEqual(game.page, .adept)
    let next = Station(store: store)
    XCTAssertEqual(next.page, .eleventh)
    next.ask()
    next.visit(1)()
    XCTAssertEqual(
      next.volume.icons, [.note]
    )
    XCTAssertEqual(next.reached, 11)
  }

  /// From 011 the games are in a group.
  func testGroup() throws {
    let game = Station(
      store: try gala(done: true)
    )
    XCTAssertEqual(
      game.volume.programs,
      [
        .root, .games, .help, .notes,
        .paint, .trash, .saver,
      ]
    )
    XCTAssertEqual(
      Volume.games, [.game, .cards]
    )
    game.toggle()
    XCTAssertTrue(game.started)
    game.start(.games)()
    XCTAssertTrue(game.grouped)
    XCTAssertTrue(game.started)
    game.group(false)()
    XCTAssertFalse(game.grouped)
    game.start(.games)()
    game.start(.cards)()
    XCTAssertEqual(game.page, .cards)
    XCTAssertFalse(game.started)
    XCTAssertFalse(game.grouped)
    XCTAssertEqual(
      game.label(.cards), "Solitaire"
    )
    XCTAssertEqual(
      game.symbol(.cards), "Cards"
    )
    game.toggle()
    game.start(.games)()
    game.toggle()
    game.toggle()
    XCTAssertFalse(game.grouped)
    game.open(.solitaireDir)
    game.open(.solitaireExe)
    XCTAssertEqual(game.page, .cards)
    XCTAssertEqual(
      ScreenID.cards.kind, "Shortcut"
    )
    let open = Station(preview: .games)
    XCTAssertTrue(open.grouped)
    XCTAssertTrue(open.started)
    XCTAssertTrue(
      Station(preview: .lineup).started
    )
  }

  /// The first win puts a fly in the
  /// jar. The game is saved as it goes.
  func testFirstWin() throws {
    let store = try gala(done: true)
    let game = Station(store: store)
    XCTAssertFalse(
      game.volume.children(of: .jar)
        .contains(.moth)
    )
    game.cards = Solitaire(deal: Deal.nth)
    let taps = Deal.taps.map(Deal.spot)
    for spot in taps.prefix(40) {
      game.play(spot)()
    }
    let later = Station(store: store)
    XCTAssertEqual(later.cards, game.cards)
    XCTAssertFalse(later.volume.ace)
    for spot in taps.dropFirst(40) {
      game.play(spot)()
    }
    XCTAssertTrue(game.cards.won)
    XCTAssertTrue(game.cards.prize)
    XCTAssertTrue(game.volume.ace)
    XCTAssertEqual(
      game.volume.children(of: .jar).last,
      .moth
    )
    XCTAssertEqual(
      game.volume.name(of: .moth),
      "FLY_003.EXE"
    )
    XCTAssertEqual(
      ScreenID.moth.source, "Solitaire"
    )
    game.shuffle()
    XCTAssertEqual(
      game.cards,
      Solitaire(deal: Deal.nth + 1)
    )
    for spot in taps {
      game.play(spot)()
    }
    XCTAssertFalse(game.cards.prize)
    let next = Station(store: store)
    XCTAssertTrue(next.volume.ace)
    XCTAssertEqual(next.cards, game.cards)
  }
}

extension XCTestCase {
  /// A save on 010, or past it.
  func gala(
    done: Bool = false
  ) throws -> UserDefaults {
    let store = try midway()
    var keys = [
      Ledger.robot, Ledger.infected,
      Ledger.cured, Ledger.clock,
      Ledger.paint, Ledger.menu,
      Ledger.rescued, Ledger.saver,
    ]
    if done {
      keys.append(Ledger.cards)
    }
    for key in keys {
      store.set(true, forKey: key)
    }
    return store
  }
}
