import 'package:comics_filter_picker/src/l10n/comics_filter_picker_l10n.dart';
import 'package:comics_filter_picker/src/presentation/form/comics_filter_picker_form.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_forms/mc_forms.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// What the user reads for a failed request, from the shared error copy.
/// The raw failure text goes to monitoring only (`McBloc`).
String failureMessage(ApiFailure failure, McL10nCoreL10n core) =>
    switch (failure) {
      ApiTimeout() => core.errorTimeout,
      ApiOffline() => core.errorNetwork,
      ApiServer() => core.errorServer,
      _ => core.errorGeneric,
    };

/// The message under [field] for [error] (the kit reports codes only).
/// `invalid` is the backend's verdict on a value it refused.
String fieldErrorMessage(
  String field,
  FieldError error,
  ComicsFilterPickerL10n l10n,
) => switch (field) {
  ComicsFilterPickerFields.name => switch (error.code) {
    ValidationCode.required => l10n.comicsFilterPickerNameRequired,
    ValidationCode.tooLong => l10n.comicsFilterPickerNameTooLong(
      error.max!.toInt(),
    ),
    _ => l10n.comicsFilterPickerNameRefused,
  },
  ComicsFilterPickerFields.format => switch (error.code) {
    ValidationCode.required => l10n.comicsFilterPickerFormatRequired,
    ValidationCode.tooLong => l10n.comicsFilterPickerFormatTooLong(
      error.max!.toInt(),
    ),
    _ => l10n.comicsFilterPickerFormatRefused,
  },
  _ => l10n.comicsFilterPickerNameRefused,
};
