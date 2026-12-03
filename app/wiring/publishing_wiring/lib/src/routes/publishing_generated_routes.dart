// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';
import 'package:publishing_wiring/src/routes/publishing_generated_targets.dart';

part 'publishing_generated_routes.g.dart';

/// The publishing group's generated flows (`mcgen wire`, T-0079): one
/// absolute route each; the app nests them under home (F-0049).
List<RouteBase> get publishingGeneratedRoutes => $appRoutes;

/// `/comics-cast/:id`: comics_cast's flow (generated).
@TypedGoRoute<ComicsCastRoute>(path: '/comics-cast/:id', name: 'comics_cast')
class ComicsCastRoute extends GoRouteData with $ComicsCastRoute {
  const ComicsCastRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().comicsCast(id);
}

/// `/comics-credits/:id`: comics_credits's flow (generated).
@TypedGoRoute<ComicsCreditsRoute>(
  path: '/comics-credits/:id',
  name: 'comics_credits',
)
class ComicsCreditsRoute extends GoRouteData with $ComicsCreditsRoute {
  const ComicsCreditsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().comicsCredits(id);
}

/// `/me/comics-filter-picker`: comics_filter_picker's flow (generated).
@TypedGoRoute<ComicsFilterPickerRoute>(
  path: '/me/comics-filter-picker',
  name: 'comics_filter_picker',
)
class ComicsFilterPickerRoute extends GoRouteData
    with $ComicsFilterPickerRoute {
  const ComicsFilterPickerRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FlowResultRoute<String>(
        extra: state.extra,
        builder: (complete) => diContainer<PublishingGeneratedRouteTargets>()
            .comicsFilterPicker(onComplete: complete),
      );
}

/// `/comics-list`: comics_list's flow (generated).
@TypedGoRoute<ComicsListRoute>(path: '/comics-list', name: 'comics_list')
class ComicsListRoute extends GoRouteData with $ComicsListRoute {
  const ComicsListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().comicsList();
}

/// `/comics-release-calendar`: comics_release_calendar's flow (generated).
@TypedGoRoute<ComicsReleaseCalendarRoute>(
  path: '/comics-release-calendar',
  name: 'comics_release_calendar',
)
class ComicsReleaseCalendarRoute extends GoRouteData
    with $ComicsReleaseCalendarRoute {
  const ComicsReleaseCalendarRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().comicsReleaseCalendar();
}

/// `/comics-search`: comics_search's flow (generated).
@TypedGoRoute<ComicsSearchRoute>(path: '/comics-search', name: 'comics_search')
class ComicsSearchRoute extends GoRouteData with $ComicsSearchRoute {
  const ComicsSearchRoute({this.q});

  final String? q;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().comicsSearch(query: q);
}

/// `/comics-variants/:id`: comics_variants's flow (generated).
@TypedGoRoute<ComicsVariantsRoute>(
  path: '/comics-variants/:id',
  name: 'comics_variants',
)
class ComicsVariantsRoute extends GoRouteData with $ComicsVariantsRoute {
  const ComicsVariantsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().comicsVariants(id);
}

/// `/creators-bibliography`: creators_bibliography's flow (generated).
@TypedGoRoute<CreatorsBibliographyRoute>(
  path: '/creators-bibliography',
  name: 'creators_bibliography',
)
class CreatorsBibliographyRoute extends GoRouteData
    with $CreatorsBibliographyRoute {
  const CreatorsBibliographyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().creatorsBibliography();
}

/// `/creators-details/:id`: creators_details's flow (generated).
@TypedGoRoute<CreatorsDetailsRoute>(
  path: '/creators-details/:id',
  name: 'creators_details',
)
class CreatorsDetailsRoute extends GoRouteData with $CreatorsDetailsRoute {
  const CreatorsDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().creatorsDetails(id);
}

/// `/creators-list`: creators_list's flow (generated).
@TypedGoRoute<CreatorsListRoute>(path: '/creators-list', name: 'creators_list')
class CreatorsListRoute extends GoRouteData with $CreatorsListRoute {
  const CreatorsListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().creatorsList();
}

/// `/creators-search`: creators_search's flow (generated).
@TypedGoRoute<CreatorsSearchRoute>(
  path: '/creators-search',
  name: 'creators_search',
)
class CreatorsSearchRoute extends GoRouteData with $CreatorsSearchRoute {
  const CreatorsSearchRoute({this.q});

  final String? q;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().creatorsSearch(query: q);
}

/// `/series-details/:id`: series_details's flow (generated).
@TypedGoRoute<SeriesDetailsRoute>(
  path: '/series-details/:id',
  name: 'series_details',
)
class SeriesDetailsRoute extends GoRouteData with $SeriesDetailsRoute {
  const SeriesDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().seriesDetails(id);
}

/// `/series-issues`: series_issues's flow (generated).
@TypedGoRoute<SeriesIssuesRoute>(path: '/series-issues', name: 'series_issues')
class SeriesIssuesRoute extends GoRouteData with $SeriesIssuesRoute {
  const SeriesIssuesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().seriesIssues();
}

/// `/series-list`: series_list's flow (generated).
@TypedGoRoute<SeriesListRoute>(path: '/series-list', name: 'series_list')
class SeriesListRoute extends GoRouteData with $SeriesListRoute {
  const SeriesListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().seriesList();
}

/// `/series-progress`: series_progress's flow (generated).
@TypedGoRoute<SeriesProgressRoute>(
  path: '/series-progress',
  name: 'series_progress',
)
class SeriesProgressRoute extends GoRouteData with $SeriesProgressRoute {
  const SeriesProgressRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().seriesProgress();
}

/// `/series-search`: series_search's flow (generated).
@TypedGoRoute<SeriesSearchRoute>(path: '/series-search', name: 'series_search')
class SeriesSearchRoute extends GoRouteData with $SeriesSearchRoute {
  const SeriesSearchRoute({this.q});

  final String? q;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().seriesSearch(query: q);
}

/// `/stories-arcs`: stories_arcs's flow (generated).
@TypedGoRoute<StoriesArcsRoute>(path: '/stories-arcs', name: 'stories_arcs')
class StoriesArcsRoute extends GoRouteData with $StoriesArcsRoute {
  const StoriesArcsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().storiesArcs();
}

/// `/stories-details/:id`: stories_details's flow (generated).
@TypedGoRoute<StoriesDetailsRoute>(
  path: '/stories-details/:id',
  name: 'stories_details',
)
class StoriesDetailsRoute extends GoRouteData with $StoriesDetailsRoute {
  const StoriesDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().storiesDetails(id);
}

/// `/stories-list`: stories_list's flow (generated).
@TypedGoRoute<StoriesListRoute>(path: '/stories-list', name: 'stories_list')
class StoriesListRoute extends GoRouteData with $StoriesListRoute {
  const StoriesListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().storiesList();
}

/// `/stories-search`: stories_search's flow (generated).
@TypedGoRoute<StoriesSearchRoute>(
  path: '/stories-search',
  name: 'stories_search',
)
class StoriesSearchRoute extends GoRouteData with $StoriesSearchRoute {
  const StoriesSearchRoute({this.q});

  final String? q;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<PublishingGeneratedRouteTargets>().storiesSearch(query: q);
}
