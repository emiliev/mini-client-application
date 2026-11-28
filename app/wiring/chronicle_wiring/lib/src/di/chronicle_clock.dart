// The chronicle group's clock and seed (moved here verbatim from
// chronicle_wiring_di_initializer.dart in T-0079, which `mcgen wire` now
// writes; this file stays hand-written). The DI initializer passes them to
// the route targets (routes.yaml `fields`).
import 'dart:math';

final Stopwatch _monotonic = Stopwatch()..start();

/// The quiz's countdown time (ADR-0014): monotonic milliseconds from a
/// `Stopwatch`, so a change of the device's wall clock cannot add or take
/// time from a question.
int chronicleClock() => _monotonic.elapsedMilliseconds;

final Random _random = Random();

/// A new round seed, uniform over the contract's range (0 to 2^31 - 1).
int chronicleSeed() => _random.nextInt(1 << 31);
