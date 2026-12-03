import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:insights_reading_stats/insights_reading_stats.dart'
    as insights_reading_stats;
import 'package:library_collection_stats/library_collection_stats.dart'
    as library_collection_stats;
import 'package:library_collections/library_collections.dart'
    as library_collections;
import 'package:library_favourites/library_favourites.dart'
    as library_favourites;
import 'package:library_history/library_history.dart' as library_history;
import 'package:library_reading_list_editor/library_reading_list_editor.dart';
import 'package:library_reading_lists/library_reading_lists.dart'
    as library_reading_lists;
import 'package:library_wiring/src/di/di_initializer.dart';
import 'package:library_wiring/src/routes/library_generated_targets.dart';
import 'package:library_wiring/src/routes/route_targets.dart';
import 'package:library_wiring/src/routes/route_targets_impl.dart';
import 'package:mc_di/mc_di.dart';
import 'package:offline_downloads/offline_downloads.dart' as offline_downloads;

/// The library group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand,
/// R15). Needs `RouterDIInitializer`, the session and api auth before it in
/// the root list; a navigator reaches the router only when first used.
class LibraryWiringDIInitializer extends McDIInitializer {
  const LibraryWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const LibraryNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<LibraryRouteTargets>(
      () => LibraryRouteTargetsImpl(
        readingListEditor: getIt<ReadingListEditorNavigator>(),
      ),
    );
    getIt.registerLazySingleton<LibraryGeneratedRouteTargets>(
      () => LibraryGeneratedRouteTargetsImpl(
        insightsReadingStats:
            getIt<insights_reading_stats.InsightsReadingStatsNavigator>(),
        libraryCollectionStats:
            getIt<library_collection_stats.LibraryCollectionStatsNavigator>(),
        libraryCollections:
            getIt<library_collections.LibraryCollectionsNavigator>(),
        libraryFavourites:
            getIt<library_favourites.LibraryFavouritesNavigator>(),
        libraryHistory: getIt<library_history.LibraryHistoryNavigator>(),
        libraryReadingLists:
            getIt<library_reading_lists.LibraryReadingListsNavigator>(),
        offlineDownloads: getIt<offline_downloads.OfflineDownloadsNavigator>(),
      ),
    );
  }
}
