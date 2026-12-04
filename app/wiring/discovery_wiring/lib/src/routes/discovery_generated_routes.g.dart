// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discovery_generated_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $discoveryExploreRoute,
  $discoveryHomeRoute,
  $discoveryRecommendationsRoute,
  $discoveryTrendingRoute,
  $helpCenterRoute,
  $helpContactRoute,
  $helpGlossaryRoute,
  $notificationsDetailsRoute,
  $notificationsInboxRoute,
  $systemStatusRoute,
];

RouteBase get $discoveryExploreRoute => GoRouteData.$route(
  path: '/discovery-explore',
  name: 'discovery_explore',
  hasOverriddenOnExit: false,
  factory: $DiscoveryExploreRoute._fromState,
);

mixin $DiscoveryExploreRoute on GoRouteData {
  static DiscoveryExploreRoute _fromState(GoRouterState state) =>
      const DiscoveryExploreRoute();

  @override
  String get location => GoRouteData.$location('/discovery-explore');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $discoveryHomeRoute => GoRouteData.$route(
  path: '/discovery-home',
  name: 'discovery_home',
  hasOverriddenOnExit: false,
  factory: $DiscoveryHomeRoute._fromState,
);

mixin $DiscoveryHomeRoute on GoRouteData {
  static DiscoveryHomeRoute _fromState(GoRouterState state) =>
      const DiscoveryHomeRoute();

  @override
  String get location => GoRouteData.$location('/discovery-home');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $discoveryRecommendationsRoute => GoRouteData.$route(
  path: '/discovery-recommendations',
  name: 'discovery_recommendations',
  hasOverriddenOnExit: false,
  factory: $DiscoveryRecommendationsRoute._fromState,
);

mixin $DiscoveryRecommendationsRoute on GoRouteData {
  static DiscoveryRecommendationsRoute _fromState(GoRouterState state) =>
      const DiscoveryRecommendationsRoute();

  @override
  String get location => GoRouteData.$location('/discovery-recommendations');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $discoveryTrendingRoute => GoRouteData.$route(
  path: '/discovery-trending',
  name: 'discovery_trending',
  hasOverriddenOnExit: false,
  factory: $DiscoveryTrendingRoute._fromState,
);

mixin $DiscoveryTrendingRoute on GoRouteData {
  static DiscoveryTrendingRoute _fromState(GoRouterState state) =>
      const DiscoveryTrendingRoute();

  @override
  String get location => GoRouteData.$location('/discovery-trending');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $helpCenterRoute => GoRouteData.$route(
  path: '/help-center',
  name: 'help_center',
  hasOverriddenOnExit: false,
  factory: $HelpCenterRoute._fromState,
);

mixin $HelpCenterRoute on GoRouteData {
  static HelpCenterRoute _fromState(GoRouterState state) =>
      HelpCenterRoute(q: state.uri.queryParameters['q']);

  HelpCenterRoute get _self => this as HelpCenterRoute;

  @override
  String get location => GoRouteData.$location(
    '/help-center',
    queryParams: {if (_self.q != null) 'q': _self.q},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $helpContactRoute => GoRouteData.$route(
  path: '/me/help-contact',
  name: 'help_contact',
  hasOverriddenOnExit: false,
  factory: $HelpContactRoute._fromState,
);

mixin $HelpContactRoute on GoRouteData {
  static HelpContactRoute _fromState(GoRouterState state) =>
      const HelpContactRoute();

  @override
  String get location => GoRouteData.$location('/me/help-contact');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $helpGlossaryRoute => GoRouteData.$route(
  path: '/help-glossary',
  name: 'help_glossary',
  hasOverriddenOnExit: false,
  factory: $HelpGlossaryRoute._fromState,
);

mixin $HelpGlossaryRoute on GoRouteData {
  static HelpGlossaryRoute _fromState(GoRouterState state) =>
      const HelpGlossaryRoute();

  @override
  String get location => GoRouteData.$location('/help-glossary');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $notificationsDetailsRoute => GoRouteData.$route(
  path: '/notifications-details/:id',
  name: 'notifications_details',
  hasOverriddenOnExit: false,
  factory: $NotificationsDetailsRoute._fromState,
);

mixin $NotificationsDetailsRoute on GoRouteData {
  static NotificationsDetailsRoute _fromState(GoRouterState state) =>
      NotificationsDetailsRoute(id: int.parse(state.pathParameters['id']!));

  NotificationsDetailsRoute get _self => this as NotificationsDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/notifications-details/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $notificationsInboxRoute => GoRouteData.$route(
  path: '/notifications-inbox',
  name: 'notifications_inbox',
  hasOverriddenOnExit: false,
  factory: $NotificationsInboxRoute._fromState,
);

mixin $NotificationsInboxRoute on GoRouteData {
  static NotificationsInboxRoute _fromState(GoRouterState state) =>
      const NotificationsInboxRoute();

  @override
  String get location => GoRouteData.$location('/notifications-inbox');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $systemStatusRoute => GoRouteData.$route(
  path: '/system-status/:id',
  name: 'system_status',
  hasOverriddenOnExit: false,
  factory: $SystemStatusRoute._fromState,
);

mixin $SystemStatusRoute on GoRouteData {
  static SystemStatusRoute _fromState(GoRouterState state) =>
      SystemStatusRoute(id: int.parse(state.pathParameters['id']!));

  SystemStatusRoute get _self => this as SystemStatusRoute;

  @override
  String get location => GoRouteData.$location(
    '/system-status/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
