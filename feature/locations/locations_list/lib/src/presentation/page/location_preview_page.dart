// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:locations_list/src/domain/model/location.dart';
import 'package:locations_list/src/l10n/locations_list_l10n.dart';
import 'package:locations_list/src/presentation/bloc/location_preview_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the location's name), for tests.
const locationPreviewTitleKey = ValueKey<String>(
  'locations_list.preview.title',
);

/// Key of the preview's location art, for tests.
const locationPreviewArtKey = ValueKey<String>('locations_list.preview.art');

/// The in-flow preview of one location (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the location's id, so another location gets a new page
/// and blocs.
class LocationPreviewPage extends StatelessWidget {
  const LocationPreviewPage({required this.location, super.key});

  /// The flow state's selection.
  final Location location;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<LocationPreviewBloc>(parameter: location),
      child: const _LocationPreviewContent(),
    );
  }
}

class _LocationPreviewContent extends StatelessWidget {
  const _LocationPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LocationsListL10n.of(context);
    return BlocBuilder<LocationPreviewBloc, Location>(
      builder: (context, location) => Scaffold(
        appBar: McAppBar(
          title: location.name,
          titleKey: locationPreviewTitleKey,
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
                    key: locationPreviewArtKey,
                    image: location.picture,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.locationsListPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<LocationPreviewBloc>().add(
                      const LocationPreviewEvent.openDetails(),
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
