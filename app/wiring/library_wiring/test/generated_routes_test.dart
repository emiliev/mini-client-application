// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:insights_reading_stats/insights_reading_stats.dart'
    as insights_reading_stats;
import 'package:library_collection_stats/library_collection_stats.dart'
    as library_collection_stats;
import 'package:library_collections/library_collections.dart'
    as library_collections;
import 'package:library_favourites/library_favourites.dart'
    as library_favourites;
import 'package:library_history/library_history.dart' as library_history;
import 'package:library_reading_lists/library_reading_lists.dart'
    as library_reading_lists;
import 'package:library_wiring/src/navigators/insights_reading_stats_navigator_impl.dart';
import 'package:library_wiring/src/navigators/library_collection_stats_navigator_impl.dart';
import 'package:library_wiring/src/navigators/library_collections_navigator_impl.dart';
import 'package:library_wiring/src/navigators/library_favourites_navigator_impl.dart';
import 'package:library_wiring/src/navigators/library_history_navigator_impl.dart';
import 'package:library_wiring/src/navigators/library_reading_lists_navigator_impl.dart';
import 'package:library_wiring/src/navigators/offline_downloads_navigator_impl.dart';
import 'package:library_wiring/src/routes/library_generated_routes.dart';
import 'package:offline_downloads/offline_downloads.dart' as offline_downloads;

void main() {
  testWidgets(
    'T-0087-AC4 every intent of insights_reading_stats\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = InsightsReadingStatsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openVisit(const insights_reading_stats.VisitId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openVisit'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openDownload(const insights_reading_stats.DownloadId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openDownload'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openVolume(const insights_reading_stats.VolumeId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openVolume'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of library_collection_stats\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = LibraryCollectionStatsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openVolume(const library_collection_stats.VolumeId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openVolume'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openShelf(const library_collection_stats.ShelfId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openShelf'));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openFavourite(const library_collection_stats.FavouriteId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openFavourite'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of library_collections\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = LibraryCollectionsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openVolume(const library_collections.VolumeId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openVolume'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of library_favourites\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = LibraryFavouritesNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openFavourite(const library_favourites.FavouriteId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openFavourite'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of library_history\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = LibraryHistoryNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openVisit(const library_history.VisitId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openVisit'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of library_reading_lists\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = LibraryReadingListsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openShelf(const library_reading_lists.ShelfId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openShelf'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of offline_downloads\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = OfflineDownloadsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openDownload(const offline_downloads.DownloadId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openDownload'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  test('every GeneratedLocations entry of the library group equals its typed route', () {
    expect(
      GeneratedLocations.insightsReadingStats,
      const InsightsReadingStatsRoute().location,
    );
    expect(
      GeneratedLocations.libraryCollectionStats,
      const LibraryCollectionStatsRoute().location,
    );
    expect(
      GeneratedLocations.libraryCollections,
      const LibraryCollectionsRoute().location,
    );
    expect(
      GeneratedLocations.libraryFavourites,
      const LibraryFavouritesRoute().location,
    );
    expect(
      GeneratedLocations.libraryHistory,
      const LibraryHistoryRoute().location,
    );
    expect(
      GeneratedLocations.libraryReadingLists,
      const LibraryReadingListsRoute().location,
    );
    expect(
      GeneratedLocations.offlineDownloads,
      const OfflineDownloadsRoute().location,
    );
  });

  test('every route of the library group is named and absolute', () {
    final routes = libraryGeneratedRoutes.whereType<GoRoute>().toList();
    expect(routes.map((r) => r.name).toList(), [
      'insights_reading_stats',
      'library_collection_stats',
      'library_collections',
      'library_favourites',
      'library_history',
      'library_reading_lists',
      'offline_downloads',
    ]);
    expect(routes.every((r) => r.path.startsWith('/')), isTrue);
  });
}
