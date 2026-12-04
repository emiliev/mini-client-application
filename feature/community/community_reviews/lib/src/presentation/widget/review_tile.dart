// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review.dart';
import 'package:community_reviews/src/presentation/bloc/community_reviews_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One review in the grid: its headline and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class ReviewTile extends StatelessWidget {
  const ReviewTile({required this.review, super.key});

  final Review review;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: review.headline,
    image: review.avatar,
    onTap: () => context.read<CommunityReviewsBloc>().add(
      CommunityReviewsEvent.preview(review),
    ),
  );
}
