part of 'store_checkout_bloc.dart';

/// What the step pages show.
sealed class StoreCheckoutState {
  const StoreCheckoutState();
}

/// Opening: the session is not looked at yet.
final class StoreCheckoutOpening extends StoreCheckoutState {
  const StoreCheckoutOpening();
}

/// The wizard: every step's values, the current step and the save's status.
final class StoreCheckoutEditing extends StoreCheckoutState {
  const StoreCheckoutEditing(this.wizard);

  final WizardState<PurchaseId> wizard;
}

/// The session the form belongs to ended (a sign-out, or another user signed
/// in). Nothing more is written; the user can only close the form.
final class StoreCheckoutSessionEnded extends StoreCheckoutState {
  const StoreCheckoutSessionEnded();
}
