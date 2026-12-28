import SwiftUI

/// The wizard who lives in the clock. He
/// takes the player for an apprentice,
/// and sets the clock for one who passes
/// his Magic 101.
struct MageView: View {
  let page: ScreenID
  let station: Station

  var body: some View {
    Panel(
      title: Text("Clock Wizard"),
      station: station
    ) {
      Sprite(asset: "Wizard", size: 84)
        .fullWidth()
      speech
    }
  }

  @ViewBuilder
  private var speech: some View {
    switch page {
    case .mage:
      Text("""
        Greetings, apprentice! I am the \
        Clock Wizard. I am here to help \
        you set up your clock.
        """)
      Text("""
        A clock is strong magic. First \
        show me what you know. Magic \
        101: four questions.
        """)
      Key(
        name: "Begin",
        action: station.show(.planet)
      )
      Key(
        name: "Cancel",
        action: station.close
      )
    case .planet:
      Text("Question 1 of 4.")
      Text("Which planet are you on?")
      answers("Mercury", "Earth", "Pluto")
    case .knock:
      Text("Question 2 of 4.")
      Text("""
        How many times must you click a \
        program to wake it?
        """)
      answers("Once", "Twice", "Thrice")
    case .naming:
      Text("Question 3 of 4.")
      Text("""
        What is the true name of the \
        folder where programs live?
        """)
      names
    case .banish:
      Text("Question 4 of 4.")
      Text("""
        A file was banished to the \
        Recycle Bin by mistake. Which \
        word brings it back?
        """)
      answers(
        "Restore", "Delete", "Abracadabra"
      )
    case .flunk:
      Text("""
        No, no, no. A mage does not guess.
        """)
      Text("""
        Magic 101 starts again, from the \
        first question.
        """)
      Key(
        name: "Start again",
        action: station.show(.planet)
      )
    default:
      Text("""
        Correct! Tick, tock. Your clock \
        is set.
        """)
      Text("""
        You are now a level 2 mage. Come \
        back when you are ready for the \
        next level.
        """)
      Key(name: "OK", action: station.close)
    }
  }

  /// The folder's names, which are never
  /// translated.
  @ViewBuilder
  private var names: some View {
    Key(
      text: Text(verbatim: Volume.original),
      action: station.answer(0)
    )
    Key(
      text: Text(verbatim: Volume.decoy),
      action: station.answer(1)
    )
    Key(
      text: Text(verbatim: Volume.renamed),
      action: station.answer(2)
    )
  }

  /// Three answers to pick from.
  @ViewBuilder
  private func answers(
    _ first: LocalizedStringKey,
    _ second: LocalizedStringKey,
    _ third: LocalizedStringKey
  ) -> some View {
    Key(
      name: first, action: station.answer(0)
    )
    Key(
      name: second,
      action: station.answer(1)
    )
    Key(
      name: third, action: station.answer(2)
    )
  }
}
