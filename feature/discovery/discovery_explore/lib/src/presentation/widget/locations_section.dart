import 'package:discovery_explore/src/domain/model/discovery_explore.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore_analytics.dart';
import 'package:discovery_explore/src/presentation/bloc/locations_bloc.dart';
import 'package:discovery_explore/src/presentation/widget/discovery_explore_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The locations section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class LocationsSection extends StatelessWidget {
  const LocationsSection({super.key});

  static const _section = DiscoveryExploreSection.locations;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryExploreL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return DiscoveryExploreSectionFrame(
      section: _section,
      title: l10n.discoveryExploreLocations,
      child: BlocBuilder<LocationsBloc, LocationsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.discoveryExploreSectionLoading(
              l10n.discoveryExploreLocations,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.discoveryExploreLocationsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.discoveryExploreLocationsError,
            error: error,
            onRetry: () =>
                context.read<LocationsBloc>().add(const LocationsEvent.retry()),
          ),
          ready: (locations) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: locations.length,
            itemBuilder: (context, i) => _LocationCard(location: locations[i]),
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
    key: ValueKey('discovery_explore.locations.${location.id.value}'),
    title: location.name,
    image: location.picture,
    onTap: () =>
        context.read<LocationsBloc>().add(LocationsEvent.open(location)),
  );
}
