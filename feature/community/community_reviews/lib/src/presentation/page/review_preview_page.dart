// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review.dart';
import 'package:community_reviews/src/l10n/community_reviews_l10n.dart';
import 'package:community_reviews/src/presentation/bloc/review_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the review's headline), for tests.
const reviewPreviewTitleKey = ValueKey<String>(
  'community_reviews.preview.title',
);

/// Key of the preview's review art, for tests.
const reviewPreviewArtKey = ValueKey<String>('community_reviews.preview.art');

/// The in-flow preview of one review (a flow page, not a route): its art,
/// its headline and its actions, each of which leaves the feature. The
/// flow keys it by the review's id, so another review gets a new page
/// and blocs.
class ReviewPreviewPage extends StatelessWidget {
  const ReviewPreviewPage({required this.review, super.key});

  /// The flow state's selection.
  final Review review;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<ReviewPreviewBloc>(parameter: review),
      child: const _ReviewPreviewContent(),
    );
  }
}

class _ReviewPreviewContent extends StatelessWidget {
  const _ReviewPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityReviewsL10n.of(context);
    return BlocBuilder<ReviewPreviewBloc, Review>(
      builder: (context, review) => Scaffold(
        appBar: McAppBar(
          title: review.headline,
          titleKey: reviewPreviewTitleKey,
        ),
        body: ListView(
          padding: McInsets.vertical,
          children: [
            Padding(
              padding: McInsets.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  McImage(
                    key: reviewPreviewArtKey,
                    image: review.avatar,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.communityReviewsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<ReviewPreviewBloc>().add(
                      const ReviewPreviewEvent.openDetails(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
