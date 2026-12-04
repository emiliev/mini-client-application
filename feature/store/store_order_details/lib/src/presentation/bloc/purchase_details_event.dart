// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'purchase_details_bloc.dart';

/// What the details page asks for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class PurchaseDetailsEvent {
  const PurchaseDetailsEvent();

  /// Loads the purchase (again): the first load, and Retry after a failure.
  const factory PurchaseDetailsEvent.load() = _Load;
}

final class _Load extends PurchaseDetailsEvent {
  const _Load();
}
