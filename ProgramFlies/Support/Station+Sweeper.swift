/// The buttons in Fly Sweeper's window.
extension Station {
  /// Look or Trap: what a tap on the
  /// board does.
  func arm(_ trapping: Bool)
    -> () -> Void {
    { self.sweeper.trapping = trapping }
  }

  /// New Game.
  func deal() {
    sweeper.deal()
  }
}
