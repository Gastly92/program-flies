/// Fly Sweeper's board: squares of the
/// disk, some with a fly behind them. An
/// open square counts the flies next to
/// it. Whatever is open is always enough
/// to work out the rest (`Sleuth`), so
/// nobody ever has to guess.
struct Board {
  static let side = 6
  static let swarm = 6
  /// How many safe squares a new board
  /// leaves closed, at least: fewer and
  /// there is nothing to work out.
  static let least = 10
  private static let all = Set(
    0..<side * side
  )

  /// Squares with a fly behind them.
  private(set) var flies: Set<Int>
  private(set) var opened: Set<Int> = []
  /// Squares the player has put a trap on.
  private(set) var traps: Set<Int> = []
  /// Closed squares the player is unsure
  /// of: a flag that changes nothing.
  private(set) var marks: Set<Int> = []
  /// The fly the player looked at, which
  /// ends the game.
  private(set) var hit: Int?
  private var dice: Dice

  /// Traps still in the player's hand.
  var left: Int {
    Self.swarm - traps.count
  }

  /// Closed squares with no fly.
  private var safe: Set<Int> {
    Self.all.subtracting(opened)
      .subtracting(flies)
  }

  private var easy: Bool {
    safe.count < Self.least
  }

  /// Every trap is on a fly.
  var won: Bool {
    traps == flies
  }

  /// The game has ended, either way.
  var over: Bool {
    won || hit != nil
  }

  /// The board `seed` always deals: the
  /// first with enough left to do.
  init(seed: UInt64) {
    var board = Self(
      dice: Dice(state: seed)
    )
    while board.easy {
      board = Self(dice: board.dice)
    }
    self = board
  }

  private init(dice: Dice) {
    var dice = dice
    let mix = Self.all.sorted()
      .shuffled(using: &dice)
    flies = Set(mix.prefix(Self.swarm))
    self.dice = dice
    let rest = mix.dropFirst(Self.swarm)
    let calm = rest.first {
      count(at: $0) == 0
    }
    opened = Set([calm ?? rest[Self.swarm]])
    settle()
  }

  /// The squares touching `spot`.
  static func near(_ spot: Int) -> Set<Int> {
    let row = spot / side
    let column = spot % side
    return all.filter {
      $0 != spot
        && abs($0 / side - row) < 2
        && abs($0 % side - column) < 2
    }
  }

  /// How many flies touch `spot`.
  func count(at spot: Int) -> Int {
    Self.near(spot).intersection(flies)
      .count
  }

  /// Whether an open square has more
  /// traps next to it than flies.
  func crowded(at spot: Int) -> Bool {
    opened.contains(spot)
      && Self.near(spot)
      .intersection(traps).count
      > count(at: spot)
  }

  /// Opens a square. A fly behind it ends
  /// the game: the player could have
  /// worked it out.
  mutating func look(_ spot: Int) {
    guard !over, !opened.contains(spot),
      !traps.contains(spot)
    else {
      return
    }
    if flies.contains(spot) {
      hit = spot
    } else {
      opened.insert(spot)
      settle()
    }
  }

  /// Puts a trap on a closed square, or
  /// takes it back.
  mutating func trap(_ spot: Int) {
    guard !over, !opened.contains(spot)
    else {
      return
    }
    if traps.remove(spot) == nil, left > 0 {
      traps.insert(spot)
      marks.remove(spot)
    }
  }

  /// Puts a flag on a closed square with
  /// no trap, or takes it back.
  mutating func mark(_ spot: Int) {
    guard !over, !opened.contains(spot),
      !traps.contains(spot)
    else {
      return
    }
    if marks.remove(spot) == nil {
      marks.insert(spot)
    }
  }

  /// Opens what a 0 makes obvious, then a
  /// safe square at a time until the rest
  /// can be worked out. A fly with only
  /// flies around it never can: then all
  /// of it opens, too easy to be dealt.
  private mutating func settle() {
    spread()
    while !Sleuth(self).solves,
      let spot = safe.sorted()
        .randomElement(using: &dice) {
      opened.insert(spot)
      spread()
    }
    traps.subtract(opened)
    marks.subtract(opened)
  }

  private mutating func spread() {
    var next = Array(opened)
    while let spot = next.popLast() {
      guard count(at: spot) == 0 else {
        continue
      }
      let fresh = Self.near(spot)
        .subtracting(opened)
      opened.formUnion(fresh)
      next += fresh
    }
  }
}

/// The same numbers for the same seed, on
/// every phone and iOS.
struct Dice: RandomNumberGenerator {
  var state: UInt64

  mutating func next() -> UInt64 {
    state &+= 0x9E37_79B9_7F4A_7C15
    var mix = state
    mix = (mix ^ (mix >> 30))
      &* 0xBF58_476D_1CE4_E5B9
    mix = (mix ^ (mix >> 27))
      &* 0x94D0_49BB_1331_11EB
    return mix ^ (mix >> 31)
  }
}

/// Works a board out as a player would,
/// from its open squares alone: nothing
/// says how many flies there are.
struct Sleuth {
  /// Among `spots` there are `flies`.
  private struct Clue {
    let spots: Set<Int>
    let flies: Int

    /// All of them hide a fly, or none.
    var plain: Bool {
      flies == 0 || flies == spots.count
    }
  }

  private let board: Board

  /// Whether every fly can be found with
  /// no guess. Each round reads one clue
  /// that is certain, or takes one clue
  /// away from another that holds it.
  var solves: Bool {
    var seen = board.opened
    var found: Set<Int> = []
    while found != board.flies {
      let clues = clues(seen, found)
      guard let sure = certain(clues)
      else {
        return false
      }
      if sure.flies == 0 {
        seen.formUnion(sure.spots)
      } else {
        found.formUnion(sure.spots)
      }
    }
    return true
  }

  init(_ board: Board) {
    self.board = board
  }

  private func clues(
    _ seen: Set<Int>, _ found: Set<Int>
  ) -> [Clue] {
    let shut = Set(
      0..<Board.side * Board.side
    )
    .subtracting(seen)
    .subtracting(found)
    var clues: [Clue] = []
    for spot in seen.sorted() {
      let near = Board.near(spot)
      let caught = near.intersection(found)
      clues.append(
        Clue(
          spots: near.intersection(shut),
          flies: board.count(at: spot)
            - caught.count
        )
      )
    }
    return clues.filter { !$0.spots.isEmpty }
  }

  private func certain(
    _ clues: [Clue]
  ) -> Clue? {
    if let clue = clues.first(
      where: \.plain
    ) {
      return clue
    }
    for part in clues {
      for whole in clues
      where part.spots
        .isStrictSubset(of: whole.spots) {
        let rest = Clue(
          spots: whole.spots
            .subtracting(part.spots),
          flies: whole.flies - part.flies
        )
        if rest.plain {
          return rest
        }
      }
    }
    return nil
  }
}
