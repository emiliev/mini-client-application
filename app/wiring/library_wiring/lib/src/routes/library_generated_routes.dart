// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:library_wiring/src/routes/library_generated_targets.dart';
import 'package:mc_di/mc_di.dart';

part 'library_generated_routes.g.dart';

/// The library group's generated flows (`mcgen wire`, T-0079): one
/// absolute route each; the app nests them under home (F-0049).
List<RouteBase> get libraryGeneratedRoutes => $appRoutes;

/// `/insights-reading-stats`: insights_reading_stats's flow (generated).
@TypedGoRoute<InsightsReadingStatsRoute>(
  path: '/insights-reading-stats',
  name: 'insights_reading_stats',
)
class InsightsReadingStatsRoute extends GoRouteData
    with $InsightsReadingStatsRoute {
  const InsightsReadingStatsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<LibraryGeneratedRouteTargets>().insightsReadingStats();
}

/// `/library-collection-stats`: library_collection_stats's flow (generated).
@TypedGoRoute<LibraryCollectionStatsRoute>(
  path: '/library-collection-stats',
  name: 'library_collection_stats',
)
class LibraryCollectionStatsRoute extends GoRouteData
    with $LibraryCollectionStatsRoute {
  const LibraryCollectionStatsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<LibraryGeneratedRouteTargets>().libraryCollectionStats();
}

/// `/library-collections`: library_collections's flow (generated).
@TypedGoRoute<LibraryCollectionsRoute>(
  path: '/library-collections',
  name: 'library_collections',
)
class LibraryCollectionsRoute extends GoRouteData
    with $LibraryCollectionsRoute {
  const LibraryCollectionsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<LibraryGeneratedRouteTargets>().libraryCollections();
}

/// `/library-favourites`: library_favourites's flow (generated).
@TypedGoRoute<LibraryFavouritesRoute>(
  path: '/library-favourites',
  name: 'library_favourites',
)
class LibraryFavouritesRoute extends GoRouteData with $LibraryFavouritesRoute {
  const LibraryFavouritesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<LibraryGeneratedRouteTargets>().libraryFavourites();
}

/// `/library-history`: library_history's flow (generated).
@TypedGoRoute<LibraryHistoryRoute>(
  path: '/library-history',
  name: 'library_history',
)
class LibraryHistoryRoute extends GoRouteData with $LibraryHistoryRoute {
  const LibraryHistoryRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<LibraryGeneratedRouteTargets>().libraryHistory();
}

/// `/library-reading-lists`: library_reading_lists's flow (generated).
@TypedGoRoute<LibraryReadingListsRoute>(
  path: '/library-reading-lists',
  name: 'library_reading_lists',
)
class LibraryReadingListsRoute extends GoRouteData
    with $LibraryReadingListsRoute {
  const LibraryReadingListsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<LibraryGeneratedRouteTargets>().libraryReadingLists();
}

/// `/offline-downloads`: offline_downloads's flow (generated).
@TypedGoRoute<OfflineDownloadsRoute>(
  path: '/offline-downloads',
  name: 'offline_downloads',
)
class OfflineDownloadsRoute extends GoRouteData with $OfflineDownloadsRoute {
  const OfflineDownloadsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<LibraryGeneratedRouteTargets>().offlineDownloads();
}
