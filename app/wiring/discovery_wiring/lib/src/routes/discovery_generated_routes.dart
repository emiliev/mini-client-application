// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/app_core.dart';
import 'package:discovery_wiring/src/routes/discovery_generated_targets.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';

part 'discovery_generated_routes.g.dart';

/// The discovery group's generated flows (`mcgen wire`, T-0079): one
/// absolute route each; the app nests them under home (F-0049).
List<RouteBase> get discoveryGeneratedRoutes => $appRoutes;

/// `/discovery-explore`: discovery_explore's flow (generated).
@TypedGoRoute<DiscoveryExploreRoute>(
  path: '/discovery-explore',
  name: 'discovery_explore',
)
class DiscoveryExploreRoute extends GoRouteData with $DiscoveryExploreRoute {
  const DiscoveryExploreRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().discoveryExplore();
}

/// `/discovery-home`: discovery_home's flow (generated).
@TypedGoRoute<DiscoveryHomeRoute>(
  path: '/discovery-home',
  name: 'discovery_home',
)
class DiscoveryHomeRoute extends GoRouteData with $DiscoveryHomeRoute {
  const DiscoveryHomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().discoveryHome();
}

/// `/discovery-recommendations`: discovery_recommendations's flow (generated).
@TypedGoRoute<DiscoveryRecommendationsRoute>(
  path: '/discovery-recommendations',
  name: 'discovery_recommendations',
)
class DiscoveryRecommendationsRoute extends GoRouteData
    with $DiscoveryRecommendationsRoute {
  const DiscoveryRecommendationsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().discoveryRecommendations();
}

/// `/discovery-trending`: discovery_trending's flow (generated).
@TypedGoRoute<DiscoveryTrendingRoute>(
  path: '/discovery-trending',
  name: 'discovery_trending',
)
class DiscoveryTrendingRoute extends GoRouteData with $DiscoveryTrendingRoute {
  const DiscoveryTrendingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().discoveryTrending();
}

/// `/help-center`: help_center's flow (generated).
@TypedGoRoute<HelpCenterRoute>(path: '/help-center', name: 'help_center')
class HelpCenterRoute extends GoRouteData with $HelpCenterRoute {
  const HelpCenterRoute({this.q});

  final String? q;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().helpCenter(query: q);
}

/// `/me/help-contact`: help_contact's flow (generated).
@TypedGoRoute<HelpContactRoute>(path: '/me/help-contact', name: 'help_contact')
class HelpContactRoute extends GoRouteData with $HelpContactRoute {
  const HelpContactRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FlowResultRoute<String>(
        extra: state.extra,
        builder: (complete) => diContainer<DiscoveryGeneratedRouteTargets>()
            .helpContact(onComplete: complete),
      );
}

/// `/help-glossary`: help_glossary's flow (generated).
@TypedGoRoute<HelpGlossaryRoute>(path: '/help-glossary', name: 'help_glossary')
class HelpGlossaryRoute extends GoRouteData with $HelpGlossaryRoute {
  const HelpGlossaryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().helpGlossary();
}

/// `/notifications-details/:id`: notifications_details's flow (generated).
@TypedGoRoute<NotificationsDetailsRoute>(
  path: '/notifications-details/:id',
  name: 'notifications_details',
)
class NotificationsDetailsRoute extends GoRouteData
    with $NotificationsDetailsRoute {
  const NotificationsDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().notificationsDetails(id);
}

/// `/notifications-inbox`: notifications_inbox's flow (generated).
@TypedGoRoute<NotificationsInboxRoute>(
  path: '/notifications-inbox',
  name: 'notifications_inbox',
)
class NotificationsInboxRoute extends GoRouteData
    with $NotificationsInboxRoute {
  const NotificationsInboxRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().notificationsInbox();
}

/// `/system-status/:id`: system_status's flow (generated).
@TypedGoRoute<SystemStatusRoute>(
  path: '/system-status/:id',
  name: 'system_status',
)
class SystemStatusRoute extends GoRouteData with $SystemStatusRoute {
  const SystemStatusRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<DiscoveryGeneratedRouteTargets>().systemStatus(id);
}
