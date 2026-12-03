// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chronicle_generated_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $eventsChronologyRoute,
  $eventsDetailsRoute,
  $eventsListRoute,
  $eventsParticipantsRoute,
  $eventsSearchRoute,
  $newsArticleRoute,
  $newsFeedRoute,
];

RouteBase get $eventsChronologyRoute => GoRouteData.$route(
  path: '/events-chronology',
  name: 'events_chronology',
  hasOverriddenOnExit: false,
  factory: $EventsChronologyRoute._fromState,
);

mixin $EventsChronologyRoute on GoRouteData {
  static EventsChronologyRoute _fromState(GoRouterState state) =>
      const EventsChronologyRoute();

  @override
  String get location => GoRouteData.$location('/events-chronology');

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

RouteBase get $eventsDetailsRoute => GoRouteData.$route(
  path: '/events-details/:id',
  name: 'events_details',
  hasOverriddenOnExit: false,
  factory: $EventsDetailsRoute._fromState,
);

mixin $EventsDetailsRoute on GoRouteData {
  static EventsDetailsRoute _fromState(GoRouterState state) =>
      EventsDetailsRoute(id: int.parse(state.pathParameters['id']!));

  EventsDetailsRoute get _self => this as EventsDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/events-details/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $eventsListRoute => GoRouteData.$route(
  path: '/events-list',
  name: 'events_list',
  hasOverriddenOnExit: false,
  factory: $EventsListRoute._fromState,
);

mixin $EventsListRoute on GoRouteData {
  static EventsListRoute _fromState(GoRouterState state) =>
      const EventsListRoute();

  @override
  String get location => GoRouteData.$location('/events-list');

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

RouteBase get $eventsParticipantsRoute => GoRouteData.$route(
  path: '/events-participants/:id',
  name: 'events_participants',
  hasOverriddenOnExit: false,
  factory: $EventsParticipantsRoute._fromState,
);

mixin $EventsParticipantsRoute on GoRouteData {
  static EventsParticipantsRoute _fromState(GoRouterState state) =>
      EventsParticipantsRoute(id: int.parse(state.pathParameters['id']!));

  EventsParticipantsRoute get _self => this as EventsParticipantsRoute;

  @override
  String get location => GoRouteData.$location(
    '/events-participants/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $eventsSearchRoute => GoRouteData.$route(
  path: '/events-search',
  name: 'events_search',
  hasOverriddenOnExit: false,
  factory: $EventsSearchRoute._fromState,
);

mixin $EventsSearchRoute on GoRouteData {
  static EventsSearchRoute _fromState(GoRouterState state) =>
      EventsSearchRoute(q: state.uri.queryParameters['q']);

  EventsSearchRoute get _self => this as EventsSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/events-search',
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

RouteBase get $newsArticleRoute => GoRouteData.$route(
  path: '/news-article/:id',
  name: 'news_article',
  hasOverriddenOnExit: false,
  factory: $NewsArticleRoute._fromState,
);

mixin $NewsArticleRoute on GoRouteData {
  static NewsArticleRoute _fromState(GoRouterState state) =>
      NewsArticleRoute(id: int.parse(state.pathParameters['id']!));

  NewsArticleRoute get _self => this as NewsArticleRoute;

  @override
  String get location => GoRouteData.$location(
    '/news-article/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $newsFeedRoute => GoRouteData.$route(
  path: '/news-feed',
  name: 'news_feed',
  hasOverriddenOnExit: false,
  factory: $NewsFeedRoute._fromState,
);

mixin $NewsFeedRoute on GoRouteData {
  static NewsFeedRoute _fromState(GoRouterState state) => const NewsFeedRoute();

  @override
  String get location => GoRouteData.$location('/news-feed');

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
