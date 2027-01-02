import XCTest

/// 010 and 011: the present on 001, and
/// Solitaire in the menu's group.
extension InstallTests {
  /// 010: the flies' present waits on
  /// 001, and its setup ends the level
  /// from there.
  @MainActor
  func unwrap(_ app: App) {
    app.button("epilogue").tap()
    let hint = app.text("""
      The flies have left a present. It \
      is waiting where everything started.
      """)
    XCTAssertTrue(hint.appears())
    app.button("close").tap()
    app.button("level").tap()
    app.button("previous").tap()
    let first = app.button("level1")
    XCTAssertTrue(first.appears())
    first.tap()
    let gift = app.button("gift")
    XCTAssertTrue(gift.appears())
    XCTAssertEqual(
      gift.label, "SOLITAIRE.EXE"
    )
    XCTAssertTrue(app.button("tag").exists)
    gift.doubleTap()
    let install = app.button("Install")
    XCTAssertTrue(install.appears())
    install.tap()
    let finish = app.button("Finish")
    XCTAssertTrue(finish.appears())
    finish.tap()
    let note = app.button("coda")
    XCTAssertTrue(note.appears(within: 15))
    XCTAssertFalse(app.button("tag").exists)
  }

  /// 011: the games are in a group, which
  /// leads back. Solitaire draws a card
  /// and deals again.
  @MainActor
  func deal(_ app: App) {
    let games = app.button("launch-games")
    let cards = app.button("launch-cards")
    app.button("fly").tap()
    XCTAssertTrue(games.appears())
    XCTAssertFalse(cards.exists)
    games.tap()
    XCTAssertTrue(cards.appears())
    app.button("group-back").tap()
    XCTAssertTrue(games.appears())
    games.tap()
    cards.tap()
    let stock = app.button("stock")
    let waste = app.button("waste")
    XCTAssertTrue(stock.appears())
    XCTAssertEqual(
      waste.label, "No card drawn"
    )
    stock.tap()
    XCTAssertNotEqual(
      waste.label, "No card drawn"
    )
    waste.tap()
    let report = app.text("report")
    XCTAssertEqual(
      report.label,
      "Now click where it goes."
    )
    app.button("New Game").tap()
    XCTAssertEqual(
      waste.label, "No card drawn"
    )
    app.button("close").tap()
    XCTAssertTrue(
      stock.waitForNonExistence(timeout: 5)
    )
  }
}
