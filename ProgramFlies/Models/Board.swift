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
  /// Whether the last look scared a fly.
  private(set) var scared = false
  /// Whether the last look found a fly
  /// with no free square to move to.
  private(set) var cornered = false
  private var dice: Dice

  /// Traps still in the player's hand.
  var left: Int {
    Self.swarm - traps.count
  }

  private var easy: Bool {
    let closed = Self.all.count
      - opened.count - Self.swarm
    return closed < Self.least
  }

  /// Every trap is on a fly.
  var won: Bool {
    traps == flies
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
    let safe = mix.dropFirst(Self.swarm)
    let calm = safe.first {
      count(at: $0) == 0
    }
    opened = Set([calm ?? safe[Self.swarm]])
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

  /// Opens a square. A fly behind it only
  /// moves to another, so a slip never
  /// ends the game.
  mutating func look(_ spot: Int) {
    guard !won, !opened.contains(spot),
      !traps.contains(spot)
    else {
      return
    }
    let found = flies.contains(spot)
    if found {
      scare(spot)
    }
    cornered = flies.contains(spot)
    scared = found && !cornered
    if !cornered {
      opened.insert(spot)
    }
    settle()
  }

  /// Puts a trap on a closed square, or
  /// takes it back.
  mutating func trap(_ spot: Int) {
    guard !won, !opened.contains(spot)
    else {
      return
    }
    scared = false
    cornered = false
    if traps.remove(spot) == nil, left > 0 {
      traps.insert(spot)
    }
  }

  /// Moves the fly at `spot` to a closed
  /// square, if any is free, and one with
  /// no trap on it if it can.
  private mutating func scare(
    _ spot: Int
  ) {
    let free = Self.all
      .subtracting(opened)
      .subtracting(flies)
    let bare = free.subtracting(traps)
    let holes = bare.isEmpty ? free : bare
    guard let hole = holes.sorted()
      .randomElement(using: &dice)
    else {
      return
    }
    flies.remove(spot)
    flies.insert(hole)
  }

  /// Opens what a 0 makes obvious, then a
  /// safe square at a time until the rest
  /// can be worked out.
  private mutating func settle() {
    spread()
    while !Sleuth(self).solves {
      let safe = Self.all
        .subtracting(opened)
        .subtracting(flies)
      if let spot = safe.sorted()
        .randomElement(using: &dice) {
        opened.insert(spot)
      }
      spread()
    }
    traps.subtract(opened)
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
/// from its open squares alone.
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
    var clues = [
      Clue(
        spots: shut,
        flies: Board.swarm - found.count
      ),
    ]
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
