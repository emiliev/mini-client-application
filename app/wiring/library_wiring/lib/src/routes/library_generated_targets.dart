// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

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
import 'package:offline_downloads/offline_downloads.dart' as offline_downloads;

/// What the library group's generated routes build (R15, T-0079): one
/// member per generated flow.
abstract interface class LibraryGeneratedRouteTargets {
  /// insights_reading_stats: `/insights-reading-stats`.
  insights_reading_stats.InsightsReadingStatsFlow insightsReadingStats();

  /// library_collection_stats: `/library-collection-stats`.
  library_collection_stats.LibraryCollectionStatsFlow libraryCollectionStats();

  /// library_collections: `/library-collections`.
  library_collections.LibraryCollectionsFlow libraryCollections();

  /// library_favourites: `/library-favourites`.
  library_favourites.LibraryFavouritesFlow libraryFavourites();

  /// library_history: `/library-history`.
  library_history.LibraryHistoryFlow libraryHistory();

  /// library_reading_lists: `/library-reading-lists`.
  library_reading_lists.LibraryReadingListsFlow libraryReadingLists();

  /// offline_downloads: `/offline-downloads`.
  offline_downloads.OfflineDownloadsFlow offlineDownloads();
}

/// Builds each generated route's flow (unannotated: no generator reads it).
class LibraryGeneratedRouteTargetsImpl implements LibraryGeneratedRouteTargets {
  const LibraryGeneratedRouteTargetsImpl({
    required insights_reading_stats.InsightsReadingStatsNavigator
    insightsReadingStats,
    required library_collection_stats.LibraryCollectionStatsNavigator
    libraryCollectionStats,
    required library_collections.LibraryCollectionsNavigator libraryCollections,
    required library_favourites.LibraryFavouritesNavigator libraryFavourites,
    required library_history.LibraryHistoryNavigator libraryHistory,
    required library_reading_lists.LibraryReadingListsNavigator
    libraryReadingLists,
    required offline_downloads.OfflineDownloadsNavigator offlineDownloads,
  }) : _insightsReadingStats = insightsReadingStats,
       _libraryCollectionStats = libraryCollectionStats,
       _libraryCollections = libraryCollections,
       _libraryFavourites = libraryFavourites,
       _libraryHistory = libraryHistory,
       _libraryReadingLists = libraryReadingLists,
       _offlineDownloads = offlineDownloads;

  final insights_reading_stats.InsightsReadingStatsNavigator
  _insightsReadingStats;
  final library_collection_stats.LibraryCollectionStatsNavigator
  _libraryCollectionStats;
  final library_collections.LibraryCollectionsNavigator _libraryCollections;
  final library_favourites.LibraryFavouritesNavigator _libraryFavourites;
  final library_history.LibraryHistoryNavigator _libraryHistory;
  final library_reading_lists.LibraryReadingListsNavigator _libraryReadingLists;
  final offline_downloads.OfflineDownloadsNavigator _offlineDownloads;

  @override
  insights_reading_stats.InsightsReadingStatsFlow insightsReadingStats() =>
      insights_reading_stats.InsightsReadingStatsFlow(
        navigator: _insightsReadingStats,
      );

  @override
  library_collection_stats.LibraryCollectionStatsFlow
  libraryCollectionStats() =>
      library_collection_stats.LibraryCollectionStatsFlow(
        navigator: _libraryCollectionStats,
      );

  @override
  library_collections.LibraryCollectionsFlow libraryCollections() =>
      library_collections.LibraryCollectionsFlow(
        navigator: _libraryCollections,
      );

  @override
  library_favourites.LibraryFavouritesFlow libraryFavourites() =>
      library_favourites.LibraryFavouritesFlow(navigator: _libraryFavourites);

  @override
  library_history.LibraryHistoryFlow libraryHistory() =>
      library_history.LibraryHistoryFlow(navigator: _libraryHistory);

  @override
  library_reading_lists.LibraryReadingListsFlow libraryReadingLists() =>
      library_reading_lists.LibraryReadingListsFlow(
        navigator: _libraryReadingLists,
      );

  @override
  offline_downloads.OfflineDownloadsFlow offlineDownloads() =>
      offline_downloads.OfflineDownloadsFlow(navigator: _offlineDownloads);
}
