/// The buttons in Fly Sweeper's window.
extension Station {
  /// Look or Trap: what a tap on the
  /// board does.
  func arm(_ trapping: Bool)
    -> () -> Void {
    { self.sweeper.trapping = trapping }
  }

  /// A tap on a square of the board.
  func probe(_ spot: Int) -> () -> Void {
    { self.sweeper.tap(spot) }
  }

  /// New Game.
  func deal() {
    sweeper.deal()
  }
}
