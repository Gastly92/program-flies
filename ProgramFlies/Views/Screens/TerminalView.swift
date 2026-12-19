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
        command
        Button(action: station.submit) {
          Text("Send")
            .fullWidth()
            .frame(minHeight: 44)
            .raised()
        }
        .testID("sendRelay")
      }
      .padding(12)
      .foregroundStyle(Chrome.phosphor)
      .background(Chrome.ink)
    }
  }

  private var command: some View {
    TextField(
      "Command",
      text: $station.input,
      prompt: Text("Command")
        .foregroundStyle(Chrome.phosphor)
    )
    .textInputAutocapitalization(.never)
    .autocorrectionDisabled()
    .submitLabel(.send)
    .onSubmit(station.submit)
    .padding(12)
    .background(.black)
    .tint(Chrome.phosphor)
    .testID("command")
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
