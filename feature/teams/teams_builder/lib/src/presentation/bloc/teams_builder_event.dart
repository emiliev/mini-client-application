part of 'teams_builder_bloc.dart';

/// What the step pages ask for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class TeamsBuilderEvent {
  const TeamsBuilderEvent();

  /// A field's value changed.
  const factory TeamsBuilderEvent.fieldChanged(String field, String value) =
      _FieldChanged;

  /// A text field lost focus: its error may show.
  const factory TeamsBuilderEvent.touched(String field) = _Touched;

  /// Next, when the step is valid.
  const factory TeamsBuilderEvent.next() = _Next;

  /// A disabled Next was tapped: the step's errors show.
  const factory TeamsBuilderEvent.blockedNext() = _BlockedNext;

  /// Back to the step before.
  const factory TeamsBuilderEvent.back() = _Back;

  /// The last step's button: send the values.
  const factory TeamsBuilderEvent.submit() = _Submit;

  /// Close the form after its session ended.
  const factory TeamsBuilderEvent.close() = _Close;
}

final class _FieldChanged extends TeamsBuilderEvent {
  const _FieldChanged(this.field, this.value);

  final String field;
  final String value;
}

final class _Touched extends TeamsBuilderEvent {
  const _Touched(this.field);

  final String field;
}

final class _Next extends TeamsBuilderEvent {
  const _Next();
}

final class _BlockedNext extends TeamsBuilderEvent {
  const _BlockedNext();
}

final class _Back extends TeamsBuilderEvent {
  const _Back();
}

final class _Submit extends TeamsBuilderEvent {
  const _Submit();
}

final class _Close extends TeamsBuilderEvent {
  const _Close();
}

/// Internal: the form opens (the session is looked at once, in a handler).
final class _Start extends TeamsBuilderEvent {
  const _Start();
}

/// Internal: the wizard controller reported a new state (outside any
/// handler; an event brings it back into the bloc, so only a handler emits).
final class _WizardChanged extends TeamsBuilderEvent {
  const _WizardChanged(this.wizard);

  final WizardState<TeamId> wizard;
}

/// Internal: the session changed (a sign-out, or another user signed in).
final class _SessionChanged extends TeamsBuilderEvent {
  const _SessionChanged();
}
