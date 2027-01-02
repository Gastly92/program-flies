/// Solitaire's window, and the group of
/// games in the taskbar's menu.
extension Station {
  /// A tap on the cards. The first win
  /// ever puts another fly in the jar.
  /// The game is saved as it goes.
  func play(_ spot: Solitaire.Spot)
    -> () -> Void {
    {
      self.cards.tap(spot)
      if self.cards.won, !self.volume.ace {
        self.ledger.keep(true, Ledger.ace)
        self.volume.ace = true
        self.cards.prize = true
      }
      self.ledger.keep(self.cards)
    }
  }

  /// New Game: the next deal.
  func shuffle() {
    cards = Solitaire(deal: cards.deal + 1)
    ledger.keep(cards)
  }

  /// A tap in the taskbar's menu: a
  /// group opens in its place, a program
  /// starts.
  func start(_ item: ScreenID)
    -> () -> Void {
    item == .games
      ? group(true) : launch(item)
  }

  /// Opens the group of games, or goes
  /// back to the menu.
  func group(_ open: Bool) -> () -> Void {
    { self.grouped = open }
  }
}
