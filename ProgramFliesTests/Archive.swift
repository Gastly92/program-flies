import Foundation

enum LegacyResult {
  case log, recovered, rejected
}

import Foundation

/// Synthetic files and relay traffic for
/// the first shift. All times are on the
/// same night. Locale and time zone cannot
/// change the evidence.
struct Archive {
  struct Tape {
    let file: String
    let time: String
    let relay: String
  }

  let tapes: [Tape]
  let answer: String

  init(seed: Int) {
    let late = seed % 3
    let stamp = 18 + seed / 3 % 40
    let base = seed / 120
    let files = ["01", "02", "03"]
    let early = ["03", "12", "07"]
    tapes = files.indices.map { index in
      let minute = index == late
        ? String(stamp) : early[index]
      return Tape(
        file: files[index],
        time: "23:\(minute)",
        relay: String(
          100 + (base + index * 317) % 900
        )
      )
    }
    answer = tapes[late].relay
  }

  func response(to input: String)
    -> LegacyResult {
    let command = input.trimmingCharacters(
      in: .whitespacesAndNewlines
    )
    if command.lowercased() == "log" {
      return .log
    }
    return command == answer
      ? .recovered : .rejected
  }
}
