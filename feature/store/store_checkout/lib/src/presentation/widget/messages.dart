import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_forms/mc_forms.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:store_checkout/src/l10n/store_checkout_l10n.dart';
import 'package:store_checkout/src/presentation/form/store_checkout_form.dart';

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
  StoreCheckoutL10n l10n,
) => switch (field) {
  StoreCheckoutFields.reference => switch (error.code) {
    ValidationCode.required => l10n.storeCheckoutReferenceRequired,
    ValidationCode.tooLong => l10n.storeCheckoutReferenceTooLong(
      error.max!.toInt(),
    ),
    _ => l10n.storeCheckoutReferenceRefused,
  },
  StoreCheckoutFields.note => switch (error.code) {
    ValidationCode.required => l10n.storeCheckoutNoteRequired,
    ValidationCode.tooLong => l10n.storeCheckoutNoteTooLong(error.max!.toInt()),
    _ => l10n.storeCheckoutNoteRefused,
  },
  _ => l10n.storeCheckoutReferenceRefused,
};
