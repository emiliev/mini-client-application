// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:news_feed/src/domain/model/article.dart';
import 'package:news_feed/src/l10n/news_feed_l10n.dart';
import 'package:news_feed/src/presentation/bloc/article_preview_bloc.dart';

/// Key of the preview's title (the article's headline), for tests.
const articlePreviewTitleKey = ValueKey<String>(
  'news_feed.preview.title',
);

/// Key of the preview's article art, for tests.
const articlePreviewArtKey = ValueKey<String>('news_feed.preview.art');

/// The in-flow preview of one article (a flow page, not a route): its art,
/// its headline and its actions, each of which leaves the feature. The
/// flow keys it by the article's id, so another article gets a new page
/// and blocs.
class ArticlePreviewPage extends StatelessWidget {
  const ArticlePreviewPage({required this.article, super.key});

  /// The flow state's selection.
  final Article article;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<ArticlePreviewBloc>(parameter: article),
      child: const _ArticlePreviewContent(),
    );
  }
}

class _ArticlePreviewContent extends StatelessWidget {
  const _ArticlePreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = NewsFeedL10n.of(context);
    return BlocBuilder<ArticlePreviewBloc, Article>(
      builder: (context, article) => Scaffold(
        appBar: McAppBar(
          title: article.headline,
          titleKey: articlePreviewTitleKey,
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
                    key: articlePreviewArtKey,
                    image: article.picture,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.newsFeedPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<ArticlePreviewBloc>().add(
                      const ArticlePreviewEvent.openDetails(),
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
