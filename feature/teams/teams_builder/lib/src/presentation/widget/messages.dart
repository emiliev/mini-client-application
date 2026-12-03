import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_forms/mc_forms.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:teams_builder/src/l10n/teams_builder_l10n.dart';
import 'package:teams_builder/src/presentation/form/teams_builder_form.dart';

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
  TeamsBuilderL10n l10n,
) => switch (field) {
  TeamsBuilderFields.name => switch (error.code) {
    ValidationCode.required => l10n.teamsBuilderNameRequired,
    ValidationCode.tooLong => l10n.teamsBuilderNameTooLong(error.max!.toInt()),
    _ => l10n.teamsBuilderNameRefused,
  },
  TeamsBuilderFields.motto => switch (error.code) {
    ValidationCode.required => l10n.teamsBuilderMottoRequired,
    ValidationCode.tooLong => l10n.teamsBuilderMottoTooLong(error.max!.toInt()),
    _ => l10n.teamsBuilderMottoRefused,
  },
  _ => l10n.teamsBuilderNameRefused,
};
