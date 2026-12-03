import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:profile_overview/src/domain/model/profile_overview.dart';
import 'package:profile_overview/src/domain/model/profile_overview_analytics.dart';
import 'package:profile_overview/src/presentation/bloc/places_bloc.dart';
import 'package:profile_overview/src/presentation/widget/profile_overview_section.dart';

/// The places section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class PlacesSection extends StatelessWidget {
  const PlacesSection({super.key});

  static const _section = ProfileOverviewSection.places;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.profileOverviewL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return ProfileOverviewSectionFrame(
      section: _section,
      title: l10n.profileOverviewPlaces,
      child: BlocBuilder<PlacesBloc, PlacesState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.profileOverviewSectionLoading(
              l10n.profileOverviewPlaces,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.profileOverviewPlacesEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.profileOverviewPlacesError,
            error: error,
            onRetry: () =>
                context.read<PlacesBloc>().add(const PlacesEvent.retry()),
          ),
          ready: (places) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: places.length,
            itemBuilder: (context, i) => _LocationCard(location: places[i]),
          ),
        ),
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  const _LocationCard({required this.location});

  final Location location;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('profile_overview.places.${location.id.value}'),
    title: location.name,
    image: location.picture,
    onTap: () => context.read<PlacesBloc>().add(PlacesEvent.open(location)),
  );
}
