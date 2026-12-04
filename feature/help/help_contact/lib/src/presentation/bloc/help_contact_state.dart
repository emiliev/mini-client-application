part of 'help_contact_bloc.dart';

/// What the step pages show.
sealed class HelpContactState {
  const HelpContactState();
}

/// Opening: the session is not looked at yet.
final class HelpContactOpening extends HelpContactState {
  const HelpContactOpening();
}

/// The wizard: every step's values, the current step and the save's status.
final class HelpContactEditing extends HelpContactState {
  const HelpContactEditing(this.wizard);

  final WizardState<TicketId> wizard;
}

/// The session the form belongs to ended (a sign-out, or another user signed
/// in). Nothing more is written; the user can only close the form.
final class HelpContactSessionEnded extends HelpContactState {
  const HelpContactSessionEnded();
}
