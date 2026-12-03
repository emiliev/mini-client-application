import 'package:mc_forms/mc_forms.dart';

/// The wizard's field names (one form over all steps, `mc_forms`).
abstract final class ComicsFilterPickerFields {
  static const String name = 'name';
  static const String format = 'format';

  /// The form field a `400`'s `parameter` names, or null for one the user
  /// cannot change.
  static String? ofParameter(String? parameter) => switch (parameter) {
    'name' => name,
    'format' => format,
    _ => null,
  };
}

/// The step ids, in order.
abstract final class ComicsFilterPickerSteps {
  static const String name = 'name';
  static const String format = 'format';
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
List<WizardStep> comicsFilterPickerSteps() => [
  WizardStep(
    ComicsFilterPickerSteps.name,
    fields: [
      FieldDef<String>(
        ComicsFilterPickerFields.name,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(40)),
        ],
      ),
    ],
  ),
  WizardStep(
    ComicsFilterPickerSteps.format,
    fields: [
      FieldDef<String>(
        ComicsFilterPickerFields.format,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(30)),
        ],
      ),
    ],
  ),
  const WizardStep(ComicsFilterPickerSteps.review, fields: []),
];

/// The wizard's values as the request body.
Map<String, Object?> comicsFilterPickerBodyOf(FormValues values) => {
  'name': (values.get<String>(ComicsFilterPickerFields.name) ?? '').trim(),
  'format': (values.get<String>(ComicsFilterPickerFields.format) ?? '').trim(),
};
