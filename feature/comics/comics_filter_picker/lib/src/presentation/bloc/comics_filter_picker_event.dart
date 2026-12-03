part of 'comics_filter_picker_bloc.dart';

/// What the step pages ask for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class ComicsFilterPickerEvent {
  const ComicsFilterPickerEvent();

  /// A field's value changed.
  const factory ComicsFilterPickerEvent.fieldChanged(
    String field,
    String value,
  ) = _FieldChanged;

  /// A text field lost focus: its error may show.
  const factory ComicsFilterPickerEvent.touched(String field) = _Touched;

  /// Next, when the step is valid.
  const factory ComicsFilterPickerEvent.next() = _Next;

  /// A disabled Next was tapped: the step's errors show.
  const factory ComicsFilterPickerEvent.blockedNext() = _BlockedNext;

  /// Back to the step before.
  const factory ComicsFilterPickerEvent.back() = _Back;

  /// The last step's button: send the values.
  const factory ComicsFilterPickerEvent.submit() = _Submit;

  /// Close the form after its session ended.
  const factory ComicsFilterPickerEvent.close() = _Close;
}

final class _FieldChanged extends ComicsFilterPickerEvent {
  const _FieldChanged(this.field, this.value);

  final String field;
  final String value;
}

final class _Touched extends ComicsFilterPickerEvent {
  const _Touched(this.field);

  final String field;
}

final class _Next extends ComicsFilterPickerEvent {
  const _Next();
}

final class _BlockedNext extends ComicsFilterPickerEvent {
  const _BlockedNext();
}

final class _Back extends ComicsFilterPickerEvent {
  const _Back();
}

final class _Submit extends ComicsFilterPickerEvent {
  const _Submit();
}

final class _Close extends ComicsFilterPickerEvent {
  const _Close();
}

/// Internal: the form opens (the session is looked at once, in a handler).
final class _Start extends ComicsFilterPickerEvent {
  const _Start();
}

/// Internal: the wizard controller reported a new state (outside any
/// handler; an event brings it back into the bloc, so only a handler emits).
final class _WizardChanged extends ComicsFilterPickerEvent {
  const _WizardChanged(this.wizard);

  final WizardState<FilterId> wizard;
}

/// Internal: the session changed (a sign-out, or another user signed in).
final class _SessionChanged extends ComicsFilterPickerEvent {
  const _SessionChanged();
}
