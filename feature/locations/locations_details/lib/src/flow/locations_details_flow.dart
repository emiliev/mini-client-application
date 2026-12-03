// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:locations_details/src/di/di_initializer.dart';
import 'package:locations_details/src/di/flow_scope.dart';
import 'package:locations_details/src/domain/model/location_id.dart';
import 'package:locations_details/src/flow/locations_details_flow_state.dart';
import 'package:locations_details/src/l10n/locations_details_l10n.dart';
import 'package:locations_details/src/navigator/locations_details_navigator.dart';
import 'package:locations_details/src/presentation/page/location_details_page.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): one location's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [locationId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [locationId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class LocationsDetailsFlow extends StatelessWidget {
  const LocationsDetailsFlow({
    required this.navigator,
    required this.locationId,
    super.key,
  });

  final LocationsDetailsNavigator navigator;

  /// The location to show.
  final LocationId locationId;

  @override
  Widget build(BuildContext context) => FeatureFlow<LocationsDetailsFlowState>(
    key: ValueKey(locationId),
    flowInitializer: const LocationsDetailsDIInitializer(),
    rootImports: locationsDetailsRootImports,
    provide: (scope) =>
        scope.registerSingleton<LocationsDetailsNavigator>(navigator),
    localizationsDelegates: const [LocationsDetailsL10n.delegate],
    state: LocationsDetailsFlowState(locationId: locationId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.locationId,
        child: const LocationDetailsPage(),
      ),
    ],
  );
}
