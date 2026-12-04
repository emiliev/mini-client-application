part of 'help_contact_bloc.dart';

/// What the step pages ask for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class HelpContactEvent {
  const HelpContactEvent();

  /// A field's value changed.
  const factory HelpContactEvent.fieldChanged(String field, String value) =
      _FieldChanged;

  /// A text field lost focus: its error may show.
  const factory HelpContactEvent.touched(String field) = _Touched;

  /// Next, when the step is valid.
  const factory HelpContactEvent.next() = _Next;

  /// A disabled Next was tapped: the step's errors show.
  const factory HelpContactEvent.blockedNext() = _BlockedNext;

  /// Back to the step before.
  const factory HelpContactEvent.back() = _Back;

  /// The last step's button: send the values.
  const factory HelpContactEvent.submit() = _Submit;

  /// Close the form after its session ended.
  const factory HelpContactEvent.close() = _Close;
}

final class _FieldChanged extends HelpContactEvent {
  const _FieldChanged(this.field, this.value);

  final String field;
  final String value;
}

final class _Touched extends HelpContactEvent {
  const _Touched(this.field);

  final String field;
}

final class _Next extends HelpContactEvent {
  const _Next();
}

final class _BlockedNext extends HelpContactEvent {
  const _BlockedNext();
}

final class _Back extends HelpContactEvent {
  const _Back();
}

final class _Submit extends HelpContactEvent {
  const _Submit();
}

final class _Close extends HelpContactEvent {
  const _Close();
}

/// Internal: the form opens (the session is looked at once, in a handler).
final class _Start extends HelpContactEvent {
  const _Start();
}

/// Internal: the wizard controller reported a new state (outside any
/// handler; an event brings it back into the bloc, so only a handler emits).
final class _WizardChanged extends HelpContactEvent {
  const _WizardChanged(this.wizard);

  final WizardState<TicketId> wizard;
}

/// Internal: the session changed (a sign-out, or another user signed in).
final class _SessionChanged extends HelpContactEvent {
  const _SessionChanged();
}
