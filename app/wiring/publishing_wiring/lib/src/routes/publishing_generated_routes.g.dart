// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publishing_generated_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $comicsCastRoute,
  $comicsCreditsRoute,
  $comicsFilterPickerRoute,
  $comicsListRoute,
  $comicsReleaseCalendarRoute,
  $comicsSearchRoute,
  $comicsVariantsRoute,
  $creatorsBibliographyRoute,
  $creatorsDetailsRoute,
  $creatorsListRoute,
  $creatorsSearchRoute,
  $seriesDetailsRoute,
  $seriesIssuesRoute,
  $seriesListRoute,
  $seriesProgressRoute,
  $seriesSearchRoute,
  $storiesArcsRoute,
  $storiesDetailsRoute,
  $storiesListRoute,
  $storiesSearchRoute,
];

RouteBase get $comicsCastRoute => GoRouteData.$route(
  path: '/comics-cast/:id',
  name: 'comics_cast',
  hasOverriddenOnExit: false,
  factory: $ComicsCastRoute._fromState,
);

mixin $ComicsCastRoute on GoRouteData {
  static ComicsCastRoute _fromState(GoRouterState state) =>
      ComicsCastRoute(id: int.parse(state.pathParameters['id']!));

  ComicsCastRoute get _self => this as ComicsCastRoute;

  @override
  String get location => GoRouteData.$location(
    '/comics-cast/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $comicsCreditsRoute => GoRouteData.$route(
  path: '/comics-credits/:id',
  name: 'comics_credits',
  hasOverriddenOnExit: false,
  factory: $ComicsCreditsRoute._fromState,
);

mixin $ComicsCreditsRoute on GoRouteData {
  static ComicsCreditsRoute _fromState(GoRouterState state) =>
      ComicsCreditsRoute(id: int.parse(state.pathParameters['id']!));

  ComicsCreditsRoute get _self => this as ComicsCreditsRoute;

  @override
  String get location => GoRouteData.$location(
    '/comics-credits/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $comicsFilterPickerRoute => GoRouteData.$route(
  path: '/me/comics-filter-picker',
  name: 'comics_filter_picker',
  hasOverriddenOnExit: false,
  factory: $ComicsFilterPickerRoute._fromState,
);

mixin $ComicsFilterPickerRoute on GoRouteData {
  static ComicsFilterPickerRoute _fromState(GoRouterState state) =>
      const ComicsFilterPickerRoute();

  @override
  String get location => GoRouteData.$location('/me/comics-filter-picker');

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

RouteBase get $comicsListRoute => GoRouteData.$route(
  path: '/comics-list',
  name: 'comics_list',
  hasOverriddenOnExit: false,
  factory: $ComicsListRoute._fromState,
);

mixin $ComicsListRoute on GoRouteData {
  static ComicsListRoute _fromState(GoRouterState state) =>
      const ComicsListRoute();

  @override
  String get location => GoRouteData.$location('/comics-list');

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

RouteBase get $comicsReleaseCalendarRoute => GoRouteData.$route(
  path: '/comics-release-calendar',
  name: 'comics_release_calendar',
  hasOverriddenOnExit: false,
  factory: $ComicsReleaseCalendarRoute._fromState,
);

mixin $ComicsReleaseCalendarRoute on GoRouteData {
  static ComicsReleaseCalendarRoute _fromState(GoRouterState state) =>
      const ComicsReleaseCalendarRoute();

  @override
  String get location => GoRouteData.$location('/comics-release-calendar');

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

RouteBase get $comicsSearchRoute => GoRouteData.$route(
  path: '/comics-search',
  name: 'comics_search',
  hasOverriddenOnExit: false,
  factory: $ComicsSearchRoute._fromState,
);

mixin $ComicsSearchRoute on GoRouteData {
  static ComicsSearchRoute _fromState(GoRouterState state) =>
      ComicsSearchRoute(q: state.uri.queryParameters['q']);

  ComicsSearchRoute get _self => this as ComicsSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/comics-search',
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

RouteBase get $comicsVariantsRoute => GoRouteData.$route(
  path: '/comics-variants/:id',
  name: 'comics_variants',
  hasOverriddenOnExit: false,
  factory: $ComicsVariantsRoute._fromState,
);

mixin $ComicsVariantsRoute on GoRouteData {
  static ComicsVariantsRoute _fromState(GoRouterState state) =>
      ComicsVariantsRoute(id: int.parse(state.pathParameters['id']!));

  ComicsVariantsRoute get _self => this as ComicsVariantsRoute;

  @override
  String get location => GoRouteData.$location(
    '/comics-variants/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $creatorsBibliographyRoute => GoRouteData.$route(
  path: '/creators-bibliography',
  name: 'creators_bibliography',
  hasOverriddenOnExit: false,
  factory: $CreatorsBibliographyRoute._fromState,
);

mixin $CreatorsBibliographyRoute on GoRouteData {
  static CreatorsBibliographyRoute _fromState(GoRouterState state) =>
      const CreatorsBibliographyRoute();

  @override
  String get location => GoRouteData.$location('/creators-bibliography');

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

RouteBase get $creatorsDetailsRoute => GoRouteData.$route(
  path: '/creators-details/:id',
  name: 'creators_details',
  hasOverriddenOnExit: false,
  factory: $CreatorsDetailsRoute._fromState,
);

mixin $CreatorsDetailsRoute on GoRouteData {
  static CreatorsDetailsRoute _fromState(GoRouterState state) =>
      CreatorsDetailsRoute(id: int.parse(state.pathParameters['id']!));

  CreatorsDetailsRoute get _self => this as CreatorsDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/creators-details/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $creatorsListRoute => GoRouteData.$route(
  path: '/creators-list',
  name: 'creators_list',
  hasOverriddenOnExit: false,
  factory: $CreatorsListRoute._fromState,
);

mixin $CreatorsListRoute on GoRouteData {
  static CreatorsListRoute _fromState(GoRouterState state) =>
      const CreatorsListRoute();

  @override
  String get location => GoRouteData.$location('/creators-list');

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

RouteBase get $creatorsSearchRoute => GoRouteData.$route(
  path: '/creators-search',
  name: 'creators_search',
  hasOverriddenOnExit: false,
  factory: $CreatorsSearchRoute._fromState,
);

mixin $CreatorsSearchRoute on GoRouteData {
  static CreatorsSearchRoute _fromState(GoRouterState state) =>
      CreatorsSearchRoute(q: state.uri.queryParameters['q']);

  CreatorsSearchRoute get _self => this as CreatorsSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/creators-search',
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

RouteBase get $seriesDetailsRoute => GoRouteData.$route(
  path: '/series-details/:id',
  name: 'series_details',
  hasOverriddenOnExit: false,
  factory: $SeriesDetailsRoute._fromState,
);

mixin $SeriesDetailsRoute on GoRouteData {
  static SeriesDetailsRoute _fromState(GoRouterState state) =>
      SeriesDetailsRoute(id: int.parse(state.pathParameters['id']!));

  SeriesDetailsRoute get _self => this as SeriesDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/series-details/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $seriesIssuesRoute => GoRouteData.$route(
  path: '/series-issues',
  name: 'series_issues',
  hasOverriddenOnExit: false,
  factory: $SeriesIssuesRoute._fromState,
);

mixin $SeriesIssuesRoute on GoRouteData {
  static SeriesIssuesRoute _fromState(GoRouterState state) =>
      const SeriesIssuesRoute();

  @override
  String get location => GoRouteData.$location('/series-issues');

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

RouteBase get $seriesListRoute => GoRouteData.$route(
  path: '/series-list',
  name: 'series_list',
  hasOverriddenOnExit: false,
  factory: $SeriesListRoute._fromState,
);

mixin $SeriesListRoute on GoRouteData {
  static SeriesListRoute _fromState(GoRouterState state) =>
      const SeriesListRoute();

  @override
  String get location => GoRouteData.$location('/series-list');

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

RouteBase get $seriesProgressRoute => GoRouteData.$route(
  path: '/series-progress',
  name: 'series_progress',
  hasOverriddenOnExit: false,
  factory: $SeriesProgressRoute._fromState,
);

mixin $SeriesProgressRoute on GoRouteData {
  static SeriesProgressRoute _fromState(GoRouterState state) =>
      const SeriesProgressRoute();

  @override
  String get location => GoRouteData.$location('/series-progress');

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

RouteBase get $seriesSearchRoute => GoRouteData.$route(
  path: '/series-search',
  name: 'series_search',
  hasOverriddenOnExit: false,
  factory: $SeriesSearchRoute._fromState,
);

mixin $SeriesSearchRoute on GoRouteData {
  static SeriesSearchRoute _fromState(GoRouterState state) =>
      SeriesSearchRoute(q: state.uri.queryParameters['q']);

  SeriesSearchRoute get _self => this as SeriesSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/series-search',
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

RouteBase get $storiesArcsRoute => GoRouteData.$route(
  path: '/stories-arcs',
  name: 'stories_arcs',
  hasOverriddenOnExit: false,
  factory: $StoriesArcsRoute._fromState,
);

mixin $StoriesArcsRoute on GoRouteData {
  static StoriesArcsRoute _fromState(GoRouterState state) =>
      const StoriesArcsRoute();

  @override
  String get location => GoRouteData.$location('/stories-arcs');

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

RouteBase get $storiesDetailsRoute => GoRouteData.$route(
  path: '/stories-details/:id',
  name: 'stories_details',
  hasOverriddenOnExit: false,
  factory: $StoriesDetailsRoute._fromState,
);

mixin $StoriesDetailsRoute on GoRouteData {
  static StoriesDetailsRoute _fromState(GoRouterState state) =>
      StoriesDetailsRoute(id: int.parse(state.pathParameters['id']!));

  StoriesDetailsRoute get _self => this as StoriesDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/stories-details/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $storiesListRoute => GoRouteData.$route(
  path: '/stories-list',
  name: 'stories_list',
  hasOverriddenOnExit: false,
  factory: $StoriesListRoute._fromState,
);

mixin $StoriesListRoute on GoRouteData {
  static StoriesListRoute _fromState(GoRouterState state) =>
      const StoriesListRoute();

  @override
  String get location => GoRouteData.$location('/stories-list');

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

RouteBase get $storiesSearchRoute => GoRouteData.$route(
  path: '/stories-search',
  name: 'stories_search',
  hasOverriddenOnExit: false,
  factory: $StoriesSearchRoute._fromState,
);

mixin $StoriesSearchRoute on GoRouteData {
  static StoriesSearchRoute _fromState(GoRouterState state) =>
      StoriesSearchRoute(q: state.uri.queryParameters['q']);

  StoriesSearchRoute get _self => this as StoriesSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/stories-search',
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
