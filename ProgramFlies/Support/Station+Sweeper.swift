/// The buttons in Fly Sweeper's window.
extension Station {
  /// Look, Trap or Flag: what a tap on
  /// the board does.
  func arm(_ tool: Sweeper.Tool)
    -> () -> Void {
    { self.sweeper.tool = tool }
  }

  /// A tap on a square of the board. The
  /// first win ever puts another fly in
  /// the jar, saved at once.
  func probe(_ spot: Int) -> () -> Void {
    {
      self.sweeper.tap(spot)
      guard self.sweeper.board.won,
        !self.volume.champion
      else {
        return
      }
      self.ledger.keep(true, Ledger.champion)
      self.volume.champion = true
      self.sweeper.prize = true
    }
  }

  /// New Game.
  func deal() {
    sweeper.deal()
  }
}
