import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats_analytics.dart';
import 'package:library_collection_stats/src/presentation/bloc/shelves_bloc.dart';
import 'package:library_collection_stats/src/presentation/widget/library_collection_stats_section.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The shelves section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class ShelvesSection extends StatelessWidget {
  const ShelvesSection({super.key});

  static const _section = LibraryCollectionStatsSection.shelves;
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
      title: l10n.libraryCollectionStatsShelves,
      child: BlocBuilder<ShelvesBloc, ShelvesState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.libraryCollectionStatsSectionLoading(
              l10n.libraryCollectionStatsShelves,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.libraryCollectionStatsShelvesEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.libraryCollectionStatsShelvesError,
            error: error,
            onRetry: () =>
                context.read<ShelvesBloc>().add(const ShelvesEvent.retry()),
          ),
          ready: (shelves) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: shelves.length,
            itemBuilder: (context, i) => _ShelfCard(shelf: shelves[i]),
          ),
        ),
      ),
    );
  }
}

class _ShelfCard extends StatelessWidget {
  const _ShelfCard({required this.shelf});

  final Shelf shelf;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('library_collection_stats.shelves.${shelf.id.value}'),
    title: shelf.name,
    image: shelf.cover,
    onTap: () => context.read<ShelvesBloc>().add(ShelvesEvent.open(shelf)),
  );
}
