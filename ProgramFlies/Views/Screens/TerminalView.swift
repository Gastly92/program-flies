import SwiftUI

struct TerminalView: View {
  @ObservedObject var station: Station

  var body: some View {
    Panel(
      title: "Terminal", station: station
    ) {
      VStack(
        alignment: .leading, spacing: 14
      ) {
        Text("RELAY CONTROL")
          .bold()
        Text("""
          Type LOG for traffic or send \
          a relay number.
          """)
        response
        TextField(
          "Command", text: $station.input
        )
        .textInputAutocapitalization(.never)
        .autocorrectionDisabled()
        .submitLabel(.send)
        .onSubmit(station.submit)
        .padding(12)
        .background(.black)
        .tint(Chrome.phosphor)
        .testID("command")
        Button(
          "Send", action: station.submit
        )
        .fullWidth()
        .frame(minHeight: 44)
        .raised()
        .testID("send")
      }
      .padding(12)
      .foregroundStyle(Chrome.phosphor)
      .background(Chrome.ink)
    }
  }

  @ViewBuilder
  private var response: some View {
    if station.page == .log {
      Text("Tape  /  Relay")
      ForEach(
        station.archive.tapes, id: \.file
      ) { tape in
        HStack {
          Text(verbatim: tape.file)
          Spacer()
          Text(verbatim: tape.relay)
        }
      }
    } else if station.page == .rejected {
      Text("No match. Try again.")
        .testID("miss")
    }
  }
}
