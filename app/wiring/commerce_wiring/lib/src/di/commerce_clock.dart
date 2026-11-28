// The commerce group's clock (moved here verbatim from
// commerce_wiring_di_initializer.dart in T-0079, which `mcgen wire` now
// writes; this file stays hand-written). The DI initializer passes it to the
// route targets (routes.yaml `fields`).
import 'package:get_it/get_it.dart';
import 'package:mc_mocked_backend/mc_mocked_backend.dart';

/// The time the store's deals count down against: the backend's. While the
/// app runs on the mocked backend (it always does in v1, ADR-0005) that is
/// its fixed clock (`2026-01-01T00:00Z`), whose deals end 1 to 8 days later;
/// a real backend would mean the device's time.
DateTime Function() commerceClock(GetIt getIt) {
  if (!getIt.isRegistered<MockBackend>()) {
    return DateTime.now;
  }
  final backend = getIt<MockBackend>();
  return () => backend.clock;
}
