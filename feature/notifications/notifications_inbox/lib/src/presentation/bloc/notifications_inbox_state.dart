// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'notifications_inbox_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class NotificationsInboxState with _$NotificationsInboxState {
  /// The first page is on its way.
  const factory NotificationsInboxState.loading() = _Loading;

  /// Something to show: items (perhaps loading or failing more), or a
  /// settled empty list.
  const factory NotificationsInboxState.success(PagedState<Alert> page) =
      _Success;

  /// The first page failed. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory NotificationsInboxState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
