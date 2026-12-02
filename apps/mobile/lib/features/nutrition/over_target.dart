/// How far past the daily target the eating is. The steps are a product choice
/// that decides how strongly to point it out, not a medical measure.
enum OverLevel {
  /// Within the target, or no target set.
  none,

  /// Up to 10% over.
  slight,

  /// More than 10% and up to 25% over.
  clear,

  /// More than 25% over.
  high,
}

/// `over` is the energy eaten past what the day allows, `target` the daily goal.
OverLevel overLevel({required int over, required int? target}) {
  if (target == null || target <= 0 || over <= 0) return OverLevel.none;
  if (over * 100 <= target * 10) return OverLevel.slight;
  if (over * 100 <= target * 25) return OverLevel.clear;
  return OverLevel.high;
}
