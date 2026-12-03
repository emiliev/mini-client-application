// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:insights_reading_stats/insights_reading_stats.dart' as _i864;
import 'package:library_collection_stats/library_collection_stats.dart'
    as _i447;
import 'package:library_collections/library_collections.dart' as _i653;
import 'package:library_favourites/library_favourites.dart' as _i576;
import 'package:library_history/library_history.dart' as _i348;
import 'package:library_reading_list_editor/library_reading_list_editor.dart'
    as _i79;
import 'package:library_reading_lists/library_reading_lists.dart' as _i943;
import 'package:library_wiring/src/navigators/insights_reading_stats_navigator_impl.dart'
    as _i487;
import 'package:library_wiring/src/navigators/library_collection_stats_navigator_impl.dart'
    as _i261;
import 'package:library_wiring/src/navigators/library_collections_navigator_impl.dart'
    as _i102;
import 'package:library_wiring/src/navigators/library_favourites_navigator_impl.dart'
    as _i401;
import 'package:library_wiring/src/navigators/library_history_navigator_impl.dart'
    as _i183;
import 'package:library_wiring/src/navigators/library_reading_lists_navigator_impl.dart'
    as _i305;
import 'package:library_wiring/src/navigators/offline_downloads_navigator_impl.dart'
    as _i24;
import 'package:library_wiring/src/navigators/reading_list_editor_navigator_impl.dart'
    as _i480;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:offline_downloads/offline_downloads.dart' as _i262;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i348.LibraryHistoryNavigator>(
      () => _i183.LibraryHistoryNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i653.LibraryCollectionsNavigator>(
      () => _i102.LibraryCollectionsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i79.ReadingListEditorNavigator>(
      () => _i480.ReadingListEditorNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i576.LibraryFavouritesNavigator>(
      () => _i401.LibraryFavouritesNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i262.OfflineDownloadsNavigator>(
      () => _i24.OfflineDownloadsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i864.InsightsReadingStatsNavigator>(
      () => _i487.InsightsReadingStatsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i447.LibraryCollectionStatsNavigator>(
      () => _i261.LibraryCollectionStatsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i943.LibraryReadingListsNavigator>(
      () => _i305.LibraryReadingListsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    return this;
  }
}
