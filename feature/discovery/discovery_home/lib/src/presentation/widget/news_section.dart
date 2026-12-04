import 'package:discovery_home/src/domain/model/discovery_home.dart';
import 'package:discovery_home/src/domain/model/discovery_home_analytics.dart';
import 'package:discovery_home/src/presentation/bloc/news_bloc.dart';
import 'package:discovery_home/src/presentation/widget/discovery_home_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The news section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class NewsSection extends StatelessWidget {
  const NewsSection({super.key});

  static const _section = DiscoveryHomeSection.news;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryHomeL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return DiscoveryHomeSectionFrame(
      section: _section,
      title: l10n.discoveryHomeNews,
      child: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.discoveryHomeSectionLoading(l10n.discoveryHomeNews),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.discoveryHomeNewsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.discoveryHomeNewsError,
            error: error,
            onRetry: () =>
                context.read<NewsBloc>().add(const NewsEvent.retry()),
          ),
          ready: (news) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: news.length,
            itemBuilder: (context, i) => _ArticleCard(article: news[i]),
          ),
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('discovery_home.news.${article.id.value}'),
    title: article.headline,
    image: article.picture,
    onTap: () => context.read<NewsBloc>().add(NewsEvent.open(article)),
  );
}
