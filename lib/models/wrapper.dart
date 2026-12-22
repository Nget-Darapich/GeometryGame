/// The wrapping paper a level is played with.
///
/// Empty on purpose: which paper the player needs (a rectangle or a circle) is
/// the kind of the level, and the size to find is the level's target. The
/// paper-roll variant (pick a roll, cut a length) is kept as a proposal in
/// `.local/proposed-code`, not in the game.
class Wrapper {
  Wrapper();

  factory Wrapper.fromJson(Map<String, dynamic> json) {
    return Wrapper();
  }
}
