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
      Steady(
        page: page, words: speech, keys: keys
      )
    }
  }

  @ViewBuilder
  private func speech(
    _ page: ScreenID
  ) -> some View {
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
        101: three questions.
        """)
    case .knock, .naming, .banish:
      question(page)
    case .flunk:
      Text("""
        No, no, no. A mage does not guess.
        """)
      Text("""
        Magic 101 starts again, from the \
        first question.
        """)
    case .tock:
      Text("""
        Fog? I see no fog. I see the \
        time, and it is magnificent.
        """)
      Text("""
        Every second is where it should \
        be. What else could be missing?
        """)
    default:
      musing(page)
    }
  }

  /// What he says once the clock is set.
  /// On 010 he tries to remember 001,
  /// there too.
  @ViewBuilder
  private func musing(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .hazy:
      Text("""
        Level 001? I must have been \
        there. I do not remember what I \
        was doing.
        """)
      Text("""
        There was no clock then. A dark \
        time. I do not like to go back.
        """)
    case .vague:
      Text("""
        So this is 001. No, nothing. I \
        remember none of it.
        """)
      Text("""
        Someone has left something here. \
        It is not a clock, so it is not \
        for me.
        """)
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
    }
  }

  @ViewBuilder
  private func question(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .knock:
      Text("Question 1 of 3.")
      Text("""
        How many times must you click a \
        program to wake it?
        """)
    case .naming:
      Text("Question 2 of 3.")
      Text("""
        What is the true name of the \
        folder where programs live?
        """)
    default:
      Text("Question 3 of 3.")
      Text("""
        A file was banished to the \
        Recycle Bin by mistake. Which \
        word brings it back?
        """)
    }
  }

  @ViewBuilder
  private func keys(
    _ page: ScreenID
  ) -> some View {
    switch page {
    case .mage:
      Key(
        name: "Begin",
        action: station.show(.knock)
      )
      Key(
        name: "Cancel",
        action: station.close
      )
    case .knock:
      answers("Once", "Twice", "Thrice")
    case .naming:
      names
    case .banish:
      answers(
        "Restore", "Delete", "Abracadabra"
      )
    case .flunk:
      Key(
        name: "Start again",
        action: station.show(.knock)
      )
    default:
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
