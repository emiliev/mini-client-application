import 'dart:async';

import 'package:discovery_explore/discovery_explore.dart' as discovery_explore;
import 'package:discovery_home/discovery_home.dart' as discovery_home;
import 'package:discovery_recommendations/discovery_recommendations.dart'
    as discovery_recommendations;
import 'package:discovery_search/discovery_search.dart';
import 'package:discovery_trending/discovery_trending.dart'
    as discovery_trending;
import 'package:discovery_wiring/src/di/di_initializer.dart';
import 'package:discovery_wiring/src/routes/discovery_generated_targets.dart';
import 'package:discovery_wiring/src/routes/route_targets.dart';
import 'package:discovery_wiring/src/routes/route_targets_impl.dart';
import 'package:get_it/get_it.dart';
import 'package:help_center/help_center.dart' as help_center;
import 'package:help_contact/help_contact.dart' as help_contact;
import 'package:help_glossary/help_glossary.dart' as help_glossary;
import 'package:mc_di/mc_di.dart';
import 'package:notifications_details/notifications_details.dart'
    as notifications_details;
import 'package:notifications_inbox/notifications_inbox.dart'
    as notifications_inbox;
import 'package:system_status/system_status.dart' as system_status;

/// The discovery group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand,
/// R15). Needs `RouterDIInitializer` before it in the root list; a navigator
/// reaches the router only when first used.
class DiscoveryWiringDIInitializer extends McDIInitializer {
  const DiscoveryWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const DiscoveryNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<DiscoveryRouteTargets>(
      () => DiscoveryRouteTargetsImpl(
        discoverySearch: getIt<DiscoverySearchNavigator>(),
      ),
    );
    getIt.registerLazySingleton<DiscoveryGeneratedRouteTargets>(
      () => DiscoveryGeneratedRouteTargetsImpl(
        discoveryExplore: getIt<discovery_explore.DiscoveryExploreNavigator>(),
        discoveryHome: getIt<discovery_home.DiscoveryHomeNavigator>(),
        discoveryRecommendations:
            getIt<
              discovery_recommendations.DiscoveryRecommendationsNavigator
            >(),
        discoveryTrending:
            getIt<discovery_trending.DiscoveryTrendingNavigator>(),
        helpCenter: getIt<help_center.HelpCenterNavigator>(),
        helpContact: getIt<help_contact.HelpContactNavigator>(),
        helpGlossary: getIt<help_glossary.HelpGlossaryNavigator>(),
        notificationsDetails:
            getIt<notifications_details.NotificationsDetailsNavigator>(),
        notificationsInbox:
            getIt<notifications_inbox.NotificationsInboxNavigator>(),
        systemStatus: getIt<system_status.SystemStatusNavigator>(),
      ),
    );
  }
}
