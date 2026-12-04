import 'package:help_contact/src/l10n/help_contact_l10n.dart';
import 'package:help_contact/src/presentation/form/help_contact_form.dart';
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
  HelpContactL10n l10n,
) => switch (field) {
  HelpContactFields.subject => switch (error.code) {
    ValidationCode.required => l10n.helpContactSubjectRequired,
    ValidationCode.tooLong => l10n.helpContactSubjectTooLong(
      error.max!.toInt(),
    ),
    _ => l10n.helpContactSubjectRefused,
  },
  HelpContactFields.message => switch (error.code) {
    ValidationCode.required => l10n.helpContactMessageRequired,
    ValidationCode.tooLong => l10n.helpContactMessageTooLong(
      error.max!.toInt(),
    ),
    _ => l10n.helpContactMessageRefused,
  },
  _ => l10n.helpContactSubjectRefused,
};
