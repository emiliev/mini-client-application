// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:locations_list/src/di/di_initializer.dart';
import 'package:locations_list/src/di/flow_scope.dart';
import 'package:locations_list/src/flow/locations_list_flow_state.dart';
import 'package:locations_list/src/l10n/locations_list_l10n.dart';
import 'package:locations_list/src/navigator/locations_list_navigator.dart';
import 'package:locations_list/src/presentation/page/location_preview_page.dart';
import 'package:locations_list/src/presentation/page/locations_list_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of locations whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class LocationsListFlow extends StatelessWidget {
  const LocationsListFlow({required this.navigator, super.key});

  final LocationsListNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<LocationsListFlowState>(
    flowInitializer: const LocationsListDIInitializer(),
    rootImports: locationsListRootImports,
    provide: (scope) =>
        scope.registerSingleton<LocationsListNavigator>(navigator),
    localizationsDelegates: const [LocationsListL10n.delegate],
    state: const LocationsListFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: LocationsListPage()),
      if (state.preview case final location?)
        McFlowPage(
          name: 'preview',
          arguments: location.id,
          child: LocationPreviewPage(
            key: ValueKey(location.id),
            location: location,
          ),
        ),
    ],
  );
}
