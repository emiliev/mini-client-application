import 'package:mc_forms/mc_forms.dart';

/// The wizard's field names (one form over all steps, `mc_forms`).
abstract final class StoreCheckoutFields {
  static const String reference = 'reference';
  static const String note = 'note';

  /// The form field a `400`'s `parameter` names, or null for one the user
  /// cannot change.
  static String? ofParameter(String? parameter) => switch (parameter) {
    'reference' => reference,
    'note' => note,
    _ => null,
  };
}

/// The step ids, in order.
abstract final class StoreCheckoutSteps {
  static const String reference = 'reference';
  static const String note = 'note';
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
List<WizardStep> storeCheckoutSteps() => [
  WizardStep(
    StoreCheckoutSteps.reference,
    fields: [
      FieldDef<String>(
        StoreCheckoutFields.reference,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(40)),
        ],
      ),
    ],
  ),
  WizardStep(
    StoreCheckoutSteps.note,
    fields: [
      FieldDef<String>(
        StoreCheckoutFields.note,
        initial: '',
        validators: [
          _trimmed(Validators.required<String>()),
          _trimmed(Validators.maxLength(200)),
        ],
      ),
    ],
  ),
  const WizardStep(StoreCheckoutSteps.review, fields: []),
];

/// The wizard's values as the request body.
Map<String, Object?> storeCheckoutBodyOf(FormValues values) => {
  'reference': (values.get<String>(StoreCheckoutFields.reference) ?? '').trim(),
  'note': (values.get<String>(StoreCheckoutFields.note) ?? '').trim(),
};
