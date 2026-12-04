part of 'community_review_compose_bloc.dart';

/// What the step pages show.
sealed class CommunityReviewComposeState {
  const CommunityReviewComposeState();
}

/// Opening: the session is not looked at yet.
final class CommunityReviewComposeOpening extends CommunityReviewComposeState {
  const CommunityReviewComposeOpening();
}

/// The wizard: every step's values, the current step and the save's status.
final class CommunityReviewComposeEditing extends CommunityReviewComposeState {
  const CommunityReviewComposeEditing(this.wizard);

  final WizardState<ReviewId> wizard;
}

/// The session the form belongs to ended (a sign-out, or another user signed
/// in). Nothing more is written; the user can only close the form.
final class CommunityReviewComposeSessionEnded
    extends CommunityReviewComposeState {
  const CommunityReviewComposeSessionEnded();
}
