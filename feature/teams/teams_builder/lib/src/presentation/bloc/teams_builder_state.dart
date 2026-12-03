part of 'teams_builder_bloc.dart';

/// What the step pages show.
sealed class TeamsBuilderState {
  const TeamsBuilderState();
}

/// Opening: the session is not looked at yet.
final class TeamsBuilderOpening extends TeamsBuilderState {
  const TeamsBuilderOpening();
}

/// The wizard: every step's values, the current step and the save's status.
final class TeamsBuilderEditing extends TeamsBuilderState {
  const TeamsBuilderEditing(this.wizard);

  final WizardState<TeamId> wizard;
}

/// The session the form belongs to ended (a sign-out, or another user signed
/// in). Nothing more is written; the user can only close the form.
final class TeamsBuilderSessionEnded extends TeamsBuilderState {
  const TeamsBuilderSessionEnded();
}
