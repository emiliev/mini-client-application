import 'package:mc_forms/mc_forms.dart';

/// The wizard's field names (one form over all steps, `mc_forms`).
abstract final class TeamsBuilderFields {
  static const String name = 'name';
  static const String motto = 'motto';

  /// The form field a `400`'s `parameter` names, or null for one the user
  /// cannot change.
  static String? ofParameter(String? parameter) => switch (parameter) {
    'name' => name,
    'motto' => motto,
    _ => null,
  };
}

/// The step ids, in order.
abstract final class TeamsBuilderSteps {
  static const String name = 'name';
  static const String motto = 'motto';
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
List<WizardStep> teamsBuilderSteps() => [
  WizardStep(
    TeamsBuilderSteps.name,
    fields: [
      FieldDef<String>(
        TeamsBuilderFields.name,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(40)),
        ],
      ),
    ],
  ),
  WizardStep(
    TeamsBuilderSteps.motto,
    fields: [
      FieldDef<String>(
        TeamsBuilderFields.motto,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(120)),
        ],
      ),
    ],
  ),
  const WizardStep(TeamsBuilderSteps.review, fields: []),
];

/// The wizard's values as the request body.
Map<String, Object?> teamsBuilderBodyOf(FormValues values) => {
  'name': (values.get<String>(TeamsBuilderFields.name) ?? '').trim(),
  'motto': (values.get<String>(TeamsBuilderFields.motto) ?? '').trim(),
};
