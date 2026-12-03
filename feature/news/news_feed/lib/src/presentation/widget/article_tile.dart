// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:news_feed/src/domain/model/article.dart';
import 'package:news_feed/src/presentation/bloc/news_feed_bloc.dart';

/// One article in the grid: its headline and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class ArticleTile extends StatelessWidget {
  const ArticleTile({required this.article, super.key});

  final Article article;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: article.headline,
    image: article.picture,
    onTap: () => context.read<NewsFeedBloc>().add(
      NewsFeedEvent.preview(article),
    ),
  );
}
