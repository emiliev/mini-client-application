part of 'comics_filter_picker_bloc.dart';

/// What the step pages show.
sealed class ComicsFilterPickerState {
  const ComicsFilterPickerState();
}

/// Opening: the session is not looked at yet.
final class ComicsFilterPickerOpening extends ComicsFilterPickerState {
  const ComicsFilterPickerOpening();
}

/// The wizard: every step's values, the current step and the save's status.
final class ComicsFilterPickerEditing extends ComicsFilterPickerState {
  const ComicsFilterPickerEditing(this.wizard);

  final WizardState<FilterId> wizard;
}

/// The session the form belongs to ended (a sign-out, or another user signed
/// in). Nothing more is written; the user can only close the form.
final class ComicsFilterPickerSessionEnded extends ComicsFilterPickerState {
  const ComicsFilterPickerSessionEnded();
}
