// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'alert_details_bloc.dart';

/// What the details page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class AlertDetailsEvent {
  const AlertDetailsEvent();

  /// Loads the alert (again): the first load, and Retry after a failure.
  const factory AlertDetailsEvent.load() = _Load;
}

final class _Load extends AlertDetailsEvent {
  const _Load();
}
