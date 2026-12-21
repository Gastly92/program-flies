import ScreenJumps

/// UI tests jump between screens
/// (`ScreenHost`'s `screenJumps`). Here,
/// not in `ScreenID.swift`, which the UI
/// tests compile without `ScreenJumps`.
extension ScreenID: Jumpable {}
