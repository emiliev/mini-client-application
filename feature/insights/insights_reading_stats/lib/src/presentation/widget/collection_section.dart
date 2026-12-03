import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats.dart';
import 'package:insights_reading_stats/src/domain/model/insights_reading_stats_analytics.dart';
import 'package:insights_reading_stats/src/presentation/bloc/collection_bloc.dart';
import 'package:insights_reading_stats/src/presentation/widget/insights_reading_stats_section.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The collection section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class CollectionSection extends StatelessWidget {
  const CollectionSection({super.key});

  static const _section = InsightsReadingStatsSection.collection;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.insightsReadingStatsL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return InsightsReadingStatsSectionFrame(
      section: _section,
      title: l10n.insightsReadingStatsCollection,
      child: BlocBuilder<CollectionBloc, CollectionState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.insightsReadingStatsSectionLoading(
              l10n.insightsReadingStatsCollection,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.insightsReadingStatsCollectionEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.insightsReadingStatsCollectionError,
            error: error,
            onRetry: () => context.read<CollectionBloc>().add(
              const CollectionEvent.retry(),
            ),
          ),
          ready: (collection) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: collection.length,
            itemBuilder: (context, i) => _VolumeCard(volume: collection[i]),
          ),
        ),
      ),
    );
  }
}

class _VolumeCard extends StatelessWidget {
  const _VolumeCard({required this.volume});

  final Volume volume;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('insights_reading_stats.collection.${volume.id.value}'),
    title: volume.title,
    image: volume.cover,
    onTap: () =>
        context.read<CollectionBloc>().add(CollectionEvent.open(volume)),
  );
}
