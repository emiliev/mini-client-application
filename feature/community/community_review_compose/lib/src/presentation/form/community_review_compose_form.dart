import 'package:mc_forms/mc_forms.dart';

/// The wizard's field names (one form over all steps, `mc_forms`).
abstract final class CommunityReviewComposeFields {
  static const String headline = 'headline';
  static const String body = 'body';

  /// The form field a `400`'s `parameter` names, or null for one the user
  /// cannot change.
  static String? ofParameter(String? parameter) => switch (parameter) {
    'headline' => headline,
    'body' => body,
    _ => null,
  };
}

/// The step ids, in order.
abstract final class CommunityReviewComposeSteps {
  static const String headline = 'headline';
  static const String body = 'body';
  static const String review = 'review';
}

/// What the form shows under a field the backend refused (its `error.code`):
/// "this value was not accepted".
FieldError serverError(String? code) =>
    const FieldError(ValidationCode.invalid);

/// Applies [rule] to the trimmed text, as the backend trims a value.
Validator<String> _trimmed(Validator<String> rule) =>
    (value) => rule(value?.trim());

/// The steps over one form. A step without fields is the review.
List<WizardStep> communityReviewComposeSteps() => [
  WizardStep(
    CommunityReviewComposeSteps.headline,
    fields: [
      FieldDef<String>(
        CommunityReviewComposeFields.headline,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(80)),
        ],
      ),
    ],
  ),
  WizardStep(
    CommunityReviewComposeSteps.body,
    fields: [
      FieldDef<String>(
        CommunityReviewComposeFields.body,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(600)),
        ],
      ),
    ],
  ),
  const WizardStep(CommunityReviewComposeSteps.review, fields: []),
];

/// The wizard's values as the request body.
Map<String, Object?> communityReviewComposeBodyOf(FormValues values) => {
  'headline': (values.get<String>(CommunityReviewComposeFields.headline) ?? '')
      .trim(),
  'body': (values.get<String>(CommunityReviewComposeFields.body) ?? '').trim(),
};
