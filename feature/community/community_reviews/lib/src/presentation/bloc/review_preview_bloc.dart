// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review.dart';
import 'package:community_reviews/src/navigator/community_reviews_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class ReviewPreviewEvent {
  const ReviewPreviewEvent();

  /// "Open details": hand over to the app.
  const factory ReviewPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends ReviewPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the review the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class ReviewPreviewBloc extends McBloc<ReviewPreviewEvent, Review> {
  ReviewPreviewBloc(
    @factoryParam Review review,
    this._navigator,
    Monitoring monitoring,
  ) : super(review, monitoring: monitoring) {
    on<ReviewPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openReview(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final CommunityReviewsNavigator _navigator;
}
