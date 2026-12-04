part of 'store_checkout_bloc.dart';

/// What the step pages ask for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class StoreCheckoutEvent {
  const StoreCheckoutEvent();

  /// A field's value changed.
  const factory StoreCheckoutEvent.fieldChanged(String field, String value) =
      _FieldChanged;

  /// A text field lost focus: its error may show.
  const factory StoreCheckoutEvent.touched(String field) = _Touched;

  /// Next, when the step is valid.
  const factory StoreCheckoutEvent.next() = _Next;

  /// A disabled Next was tapped: the step's errors show.
  const factory StoreCheckoutEvent.blockedNext() = _BlockedNext;

  /// Back to the step before.
  const factory StoreCheckoutEvent.back() = _Back;

  /// The last step's button: send the values.
  const factory StoreCheckoutEvent.submit() = _Submit;

  /// Close the form after its session ended.
  const factory StoreCheckoutEvent.close() = _Close;
}

final class _FieldChanged extends StoreCheckoutEvent {
  const _FieldChanged(this.field, this.value);

  final String field;
  final String value;
}

final class _Touched extends StoreCheckoutEvent {
  const _Touched(this.field);

  final String field;
}

final class _Next extends StoreCheckoutEvent {
  const _Next();
}

final class _BlockedNext extends StoreCheckoutEvent {
  const _BlockedNext();
}

final class _Back extends StoreCheckoutEvent {
  const _Back();
}

final class _Submit extends StoreCheckoutEvent {
  const _Submit();
}

final class _Close extends StoreCheckoutEvent {
  const _Close();
}

/// Internal: the form opens (the session is looked at once, in a handler).
final class _Start extends StoreCheckoutEvent {
  const _Start();
}

/// Internal: the wizard controller reported a new state (outside any
/// handler; an event brings it back into the bloc, so only a handler emits).
final class _WizardChanged extends StoreCheckoutEvent {
  const _WizardChanged(this.wizard);

  final WizardState<PurchaseId> wizard;
}

/// Internal: the session changed (a sign-out, or another user signed in).
final class _SessionChanged extends StoreCheckoutEvent {
  const _SessionChanged();
}
