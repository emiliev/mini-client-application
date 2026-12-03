import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats_analytics.dart';
import 'package:library_collection_stats/src/presentation/bloc/favourites_bloc.dart';
import 'package:library_collection_stats/src/presentation/widget/library_collection_stats_section.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The favourites section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class FavouritesSection extends StatelessWidget {
  const FavouritesSection({super.key});

  static const _section = LibraryCollectionStatsSection.favourites;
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
      title: l10n.libraryCollectionStatsFavourites,
      child: BlocBuilder<FavouritesBloc, FavouritesState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.libraryCollectionStatsSectionLoading(
              l10n.libraryCollectionStatsFavourites,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.libraryCollectionStatsFavouritesEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.libraryCollectionStatsFavouritesError,
            error: error,
            onRetry: () => context.read<FavouritesBloc>().add(
              const FavouritesEvent.retry(),
            ),
          ),
          ready: (favourites) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: favourites.length,
            itemBuilder: (context, i) =>
                _FavouriteCard(favourite: favourites[i]),
          ),
        ),
      ),
    );
  }
}

class _FavouriteCard extends StatelessWidget {
  const _FavouriteCard({required this.favourite});

  final Favourite favourite;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('library_collection_stats.favourites.${favourite.id.value}'),
    title: favourite.title,
    image: favourite.cover,
    onTap: () =>
        context.read<FavouritesBloc>().add(FavouritesEvent.open(favourite)),
  );
}
