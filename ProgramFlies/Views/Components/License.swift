import SwiftUI

/// C:\LICENSE.TXT: far too long, with the
/// product key at the very end, in a box
/// as wide as the page. Holding the box
/// offers to copy all of the key: a
/// selection would take only the part
/// between two dashes.
struct License: View {
  var body: some View {
    VStack(
      alignment: .leading, spacing: 18
    ) {
      opening
      middle
      ending
      Text(verbatim: Volume.key)
        .bold()
        .textSelection(.disabled)
        .padding(.vertical, 18)
        .fullWidth()
        .background(.white)
        .border(Chrome.ink)
        .contentShape(Rectangle())
        .contextMenu {
          Button(
            "Copy", action: Clipboard.fill
          )
        }
    }
    .textSelection(.enabled)
  }

  @ViewBuilder
  private var opening: some View {
    Text("LICENSE AGREEMENT")
    Text("""
      Please read this carefully. By \
      owning a computer, you agree that \
      you have read this carefully.
      """)
    Text("""
      1. This license is between you \
      and the computer. The computer \
      has already signed.
      """)
    Text("""
      2. You may use this computer to \
      do things. You may not ask what \
      the things are for.
      """)
    Text("""
      3. The computer is allowed to be \
      slow. When the computer is slow, \
      you agree to look out of a \
      window. A real one.
      """)
    Text("""
      4. Do not turn off the computer \
      while it is on.
      """)
    Text("""
      5. If something is not working, \
      turn the computer off and on \
      again. See section 4.
      """)
    Text("""
      6. Flies are not covered by this \
      warranty.
      """)
  }

  @ViewBuilder
  private var middle: some View {
    Text("""
      7. Flies are not covered by any \
      other warranty either. We have \
      asked.
      """)
    Text("""
      8. Food is not allowed near the \
      keyboard. The crumbs already in \
      there may stay.
      """)
    Text("""
      9. You may make one copy of this \
      license. Please do not. It is \
      long enough.
      """)
    Text("""
      10. The cup holder at the front \
      of the computer is not a cup \
      holder.
      """)
    Text("""
      11. All file names are the \
      property of their files.
      """)
    Text("""
      12. A file that has been deleted \
      has the right to be forgotten, or \
      to be restored, whichever comes \
      first.
      """)
    Text("""
      13. The clock is a promise, not a \
      guarantee.
      """)
    Text("""
      14. If the computer makes a new \
      noise, you agree to say “that is \
      new” and carry on.
      """)
  }

  @ViewBuilder
  private var ending: some View {
    Text("""
      15. Nobody has reached section 15 \
      before. We do not really know \
      what to put here.
      """)
    Text("""
      16. Here is a recipe for soup. \
      Water. Soup. Heat until soup.
      """)
    Text("""
      17. The author of this license \
      would like to say hello. It gets \
      quiet down here.
      """)
    Text("""
      18. The robot by the clock came \
      with the computer. It cannot be \
      returned. We have asked about \
      that too.
      """)
    Text("""
      19. The robot says it has read \
      this license. It has not.
      """)
    Text("""
      20. Any fly living in this \
      computer is a guest. A guest who \
      eats the stickers is still a \
      guest.
      """)
    Text("""
      21. This section is empty on \
      purpose.
      """)
    Text("""
      22. That was the last section. \
      You read to the end. Nobody does. \
      As a reward, here is your new \
      product key:
      """)
  }
}
