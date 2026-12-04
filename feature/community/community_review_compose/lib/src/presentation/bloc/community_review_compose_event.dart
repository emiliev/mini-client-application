part of 'community_review_compose_bloc.dart';

/// What the step pages ask for. Hand-written sealed events with private
/// cases (Tide), so a page can only create them through the factories.
sealed class CommunityReviewComposeEvent {
  const CommunityReviewComposeEvent();

  /// A field's value changed.
  const factory CommunityReviewComposeEvent.fieldChanged(
    String field,
    String value,
  ) = _FieldChanged;

  /// A text field lost focus: its error may show.
  const factory CommunityReviewComposeEvent.touched(String field) = _Touched;

  /// Next, when the step is valid.
  const factory CommunityReviewComposeEvent.next() = _Next;

  /// A disabled Next was tapped: the step's errors show.
  const factory CommunityReviewComposeEvent.blockedNext() = _BlockedNext;

  /// Back to the step before.
  const factory CommunityReviewComposeEvent.back() = _Back;

  /// The last step's button: send the values.
  const factory CommunityReviewComposeEvent.submit() = _Submit;

  /// Close the form after its session ended.
  const factory CommunityReviewComposeEvent.close() = _Close;
}

final class _FieldChanged extends CommunityReviewComposeEvent {
  const _FieldChanged(this.field, this.value);

  final String field;
  final String value;
}

final class _Touched extends CommunityReviewComposeEvent {
  const _Touched(this.field);

  final String field;
}

final class _Next extends CommunityReviewComposeEvent {
  const _Next();
}

final class _BlockedNext extends CommunityReviewComposeEvent {
  const _BlockedNext();
}

final class _Back extends CommunityReviewComposeEvent {
  const _Back();
}

final class _Submit extends CommunityReviewComposeEvent {
  const _Submit();
}

final class _Close extends CommunityReviewComposeEvent {
  const _Close();
}

/// Internal: the form opens (the session is looked at once, in a handler).
final class _Start extends CommunityReviewComposeEvent {
  const _Start();
}

/// Internal: the wizard controller reported a new state (outside any
/// handler; an event brings it back into the bloc, so only a handler emits).
final class _WizardChanged extends CommunityReviewComposeEvent {
  const _WizardChanged(this.wizard);

  final WizardState<ReviewId> wizard;
}

/// Internal: the session changed (a sign-out, or another user signed in).
final class _SessionChanged extends CommunityReviewComposeEvent {
  const _SessionChanged();
}
