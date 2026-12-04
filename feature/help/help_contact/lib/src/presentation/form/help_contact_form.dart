import 'package:mc_forms/mc_forms.dart';

/// The wizard's field names (one form over all steps, `mc_forms`).
abstract final class HelpContactFields {
  static const String subject = 'subject';
  static const String message = 'message';

  /// The form field a `400`'s `parameter` names, or null for one the user
  /// cannot change.
  static String? ofParameter(String? parameter) => switch (parameter) {
    'subject' => subject,
    'message' => message,
    _ => null,
  };
}

/// The step ids, in order.
abstract final class HelpContactSteps {
  static const String subject = 'subject';
  static const String message = 'message';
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
List<WizardStep> helpContactSteps() => [
  WizardStep(
    HelpContactSteps.subject,
    fields: [
      FieldDef<String>(
        HelpContactFields.subject,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(60)),
        ],
      ),
    ],
  ),
  WizardStep(
    HelpContactSteps.message,
    fields: [
      FieldDef<String>(
        HelpContactFields.message,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(400)),
        ],
      ),
    ],
  ),
  const WizardStep(HelpContactSteps.review, fields: []),
];

/// The wizard's values as the request body.
Map<String, Object?> helpContactBodyOf(FormValues values) => {
  'subject': (values.get<String>(HelpContactFields.subject) ?? '').trim(),
  'message': (values.get<String>(HelpContactFields.message) ?? '').trim(),
};
