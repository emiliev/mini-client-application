// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:comics_cast/comics_cast.dart' as _i341;
import 'package:comics_credits/comics_credits.dart' as _i144;
import 'package:comics_details/comics_details.dart' as _i111;
import 'package:comics_filter_picker/comics_filter_picker.dart' as _i110;
import 'package:comics_list/comics_list.dart' as _i916;
import 'package:comics_release_calendar/comics_release_calendar.dart' as _i1053;
import 'package:comics_search/comics_search.dart' as _i378;
import 'package:comics_variants/comics_variants.dart' as _i592;
import 'package:creators_bibliography/creators_bibliography.dart' as _i159;
import 'package:creators_details/creators_details.dart' as _i428;
import 'package:creators_list/creators_list.dart' as _i748;
import 'package:creators_search/creators_search.dart' as _i380;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:publishing_wiring/src/navigators/comics_cast_navigator_impl.dart'
    as _i390;
import 'package:publishing_wiring/src/navigators/comics_credits_navigator_impl.dart'
    as _i268;
import 'package:publishing_wiring/src/navigators/comics_details_navigator_impl.dart'
    as _i112;
import 'package:publishing_wiring/src/navigators/comics_filter_picker_navigator_impl.dart'
    as _i962;
import 'package:publishing_wiring/src/navigators/comics_list_navigator_impl.dart'
    as _i163;
import 'package:publishing_wiring/src/navigators/comics_release_calendar_navigator_impl.dart'
    as _i718;
import 'package:publishing_wiring/src/navigators/comics_search_navigator_impl.dart'
    as _i356;
import 'package:publishing_wiring/src/navigators/comics_variants_navigator_impl.dart'
    as _i711;
import 'package:publishing_wiring/src/navigators/creators_bibliography_navigator_impl.dart'
    as _i739;
import 'package:publishing_wiring/src/navigators/creators_details_navigator_impl.dart'
    as _i1005;
import 'package:publishing_wiring/src/navigators/creators_list_navigator_impl.dart'
    as _i536;
import 'package:publishing_wiring/src/navigators/creators_search_navigator_impl.dart'
    as _i417;
import 'package:publishing_wiring/src/navigators/series_details_navigator_impl.dart'
    as _i373;
import 'package:publishing_wiring/src/navigators/series_issues_navigator_impl.dart'
    as _i795;
import 'package:publishing_wiring/src/navigators/series_list_navigator_impl.dart'
    as _i34;
import 'package:publishing_wiring/src/navigators/series_progress_navigator_impl.dart'
    as _i1054;
import 'package:publishing_wiring/src/navigators/series_search_navigator_impl.dart'
    as _i744;
import 'package:publishing_wiring/src/navigators/stories_arcs_navigator_impl.dart'
    as _i938;
import 'package:publishing_wiring/src/navigators/stories_details_navigator_impl.dart'
    as _i403;
import 'package:publishing_wiring/src/navigators/stories_list_navigator_impl.dart'
    as _i142;
import 'package:publishing_wiring/src/navigators/stories_search_navigator_impl.dart'
    as _i9;
import 'package:series_details/series_details.dart' as _i107;
import 'package:series_issues/series_issues.dart' as _i997;
import 'package:series_list/series_list.dart' as _i35;
import 'package:series_progress/series_progress.dart' as _i578;
import 'package:series_search/series_search.dart' as _i819;
import 'package:stories_arcs/stories_arcs.dart' as _i119;
import 'package:stories_details/stories_details.dart' as _i815;
import 'package:stories_list/stories_list.dart' as _i423;
import 'package:stories_search/stories_search.dart' as _i577;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i577.StoriesSearchNavigator>(
      () => _i9.StoriesSearchNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i107.SeriesDetailsNavigator>(
      () => _i373.SeriesDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i428.CreatorsDetailsNavigator>(
      () => _i1005.CreatorsDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i997.SeriesIssuesNavigator>(
      () => _i795.SeriesIssuesNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i1053.ComicsReleaseCalendarNavigator>(
      () => _i718.ComicsReleaseCalendarNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i341.ComicsCastNavigator>(
      () => _i390.ComicsCastNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i119.StoriesArcsNavigator>(
      () => _i938.StoriesArcsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i378.ComicsSearchNavigator>(
      () => _i356.ComicsSearchNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i592.ComicsVariantsNavigator>(
      () => _i711.ComicsVariantsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i578.SeriesProgressNavigator>(
      () => _i1054.SeriesProgressNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i144.ComicsCreditsNavigator>(
      () => _i268.ComicsCreditsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i748.CreatorsListNavigator>(
      () => _i536.CreatorsListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i110.ComicsFilterPickerNavigator>(
      () => _i962.ComicsFilterPickerNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i423.StoriesListNavigator>(
      () => _i142.StoriesListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i916.ComicsListNavigator>(
      () => _i163.ComicsListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i35.SeriesListNavigator>(
      () => _i34.SeriesListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i111.ComicsDetailsNavigator>(
      () => _i112.ComicsDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i380.CreatorsSearchNavigator>(
      () => _i417.CreatorsSearchNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i819.SeriesSearchNavigator>(
      () => _i744.SeriesSearchNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i159.CreatorsBibliographyNavigator>(
      () => _i739.CreatorsBibliographyNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i815.StoriesDetailsNavigator>(
      () => _i403.StoriesDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    return this;
  }
}
