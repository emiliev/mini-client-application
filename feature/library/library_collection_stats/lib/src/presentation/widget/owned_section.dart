import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats_analytics.dart';
import 'package:library_collection_stats/src/presentation/bloc/owned_bloc.dart';
import 'package:library_collection_stats/src/presentation/widget/library_collection_stats_section.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The owned section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class OwnedSection extends StatelessWidget {
  const OwnedSection({super.key});

  static const _section = LibraryCollectionStatsSection.owned;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.libraryCollectionStatsL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return LibraryCollectionStatsSectionFrame(
      section: _section,
      title: l10n.libraryCollectionStatsOwned,
      child: BlocBuilder<OwnedBloc, OwnedState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.libraryCollectionStatsSectionLoading(
              l10n.libraryCollectionStatsOwned,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.libraryCollectionStatsOwnedEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.libraryCollectionStatsOwnedError,
            error: error,
            onRetry: () =>
                context.read<OwnedBloc>().add(const OwnedEvent.retry()),
          ),
          ready: (owned) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: owned.length,
            itemBuilder: (context, i) => _VolumeCard(volume: owned[i]),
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
    key: ValueKey('library_collection_stats.owned.${volume.id.value}'),
    title: volume.title,
    image: volume.cover,
    onTap: () => context.read<OwnedBloc>().add(OwnedEvent.open(volume)),
  );
}
