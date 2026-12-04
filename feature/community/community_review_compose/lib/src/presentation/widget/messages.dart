import 'package:community_review_compose/src/l10n/community_review_compose_l10n.dart';
import 'package:community_review_compose/src/presentation/form/community_review_compose_form.dart';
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
  CommunityReviewComposeL10n l10n,
) => switch (field) {
  CommunityReviewComposeFields.headline => switch (error.code) {
    ValidationCode.required => l10n.communityReviewComposeHeadlineRequired,
    ValidationCode.tooLong => l10n.communityReviewComposeHeadlineTooLong(
      error.max!.toInt(),
    ),
    _ => l10n.communityReviewComposeHeadlineRefused,
  },
  CommunityReviewComposeFields.body => switch (error.code) {
    ValidationCode.required => l10n.communityReviewComposeBodyRequired,
    ValidationCode.tooLong => l10n.communityReviewComposeBodyTooLong(
      error.max!.toInt(),
    ),
    _ => l10n.communityReviewComposeBodyRefused,
  },
  _ => l10n.communityReviewComposeHeadlineRefused,
};
