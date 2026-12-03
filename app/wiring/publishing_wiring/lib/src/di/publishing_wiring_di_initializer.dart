import 'dart:async';

import 'package:comics_cast/comics_cast.dart' as comics_cast;
import 'package:comics_credits/comics_credits.dart' as comics_credits;
import 'package:comics_details/comics_details.dart';
import 'package:comics_filter_picker/comics_filter_picker.dart'
    as comics_filter_picker;
import 'package:comics_list/comics_list.dart' as comics_list;
import 'package:comics_release_calendar/comics_release_calendar.dart'
    as comics_release_calendar;
import 'package:comics_search/comics_search.dart' as comics_search;
import 'package:comics_variants/comics_variants.dart' as comics_variants;
import 'package:creators_bibliography/creators_bibliography.dart'
    as creators_bibliography;
import 'package:creators_details/creators_details.dart' as creators_details;
import 'package:creators_list/creators_list.dart' as creators_list;
import 'package:creators_search/creators_search.dart' as creators_search;
import 'package:get_it/get_it.dart';
import 'package:mc_di/mc_di.dart';
import 'package:publishing_wiring/src/di/di_initializer.dart';
import 'package:publishing_wiring/src/routes/publishing_generated_targets.dart';
import 'package:publishing_wiring/src/routes/route_targets.dart';
import 'package:publishing_wiring/src/routes/route_targets_impl.dart';
import 'package:series_details/series_details.dart' as series_details;
import 'package:series_issues/series_issues.dart' as series_issues;
import 'package:series_list/series_list.dart' as series_list;
import 'package:series_progress/series_progress.dart' as series_progress;
import 'package:series_search/series_search.dart' as series_search;
import 'package:stories_arcs/stories_arcs.dart' as stories_arcs;
import 'package:stories_details/stories_details.dart' as stories_details;
import 'package:stories_list/stories_list.dart' as stories_list;
import 'package:stories_search/stories_search.dart' as stories_search;

/// The publishing group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand,
/// R15). Needs `RouterDIInitializer`, the session and api auth before it in
/// the root list; a navigator reaches the router only when first used.
class PublishingWiringDIInitializer extends McDIInitializer {
  const PublishingWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const PublishingNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<PublishingRouteTargets>(
      () => PublishingRouteTargetsImpl(
        comicsDetails: getIt<ComicsDetailsNavigator>(),
      ),
    );
    getIt.registerLazySingleton<PublishingGeneratedRouteTargets>(
      () => PublishingGeneratedRouteTargetsImpl(
        comicsCast: getIt<comics_cast.ComicsCastNavigator>(),
        comicsCredits: getIt<comics_credits.ComicsCreditsNavigator>(),
        comicsFilterPicker:
            getIt<comics_filter_picker.ComicsFilterPickerNavigator>(),
        comicsList: getIt<comics_list.ComicsListNavigator>(),
        comicsReleaseCalendar:
            getIt<comics_release_calendar.ComicsReleaseCalendarNavigator>(),
        comicsSearch: getIt<comics_search.ComicsSearchNavigator>(),
        comicsVariants: getIt<comics_variants.ComicsVariantsNavigator>(),
        creatorsBibliography:
            getIt<creators_bibliography.CreatorsBibliographyNavigator>(),
        creatorsDetails: getIt<creators_details.CreatorsDetailsNavigator>(),
        creatorsList: getIt<creators_list.CreatorsListNavigator>(),
        creatorsSearch: getIt<creators_search.CreatorsSearchNavigator>(),
        seriesDetails: getIt<series_details.SeriesDetailsNavigator>(),
        seriesIssues: getIt<series_issues.SeriesIssuesNavigator>(),
        seriesList: getIt<series_list.SeriesListNavigator>(),
        seriesProgress: getIt<series_progress.SeriesProgressNavigator>(),
        seriesSearch: getIt<series_search.SeriesSearchNavigator>(),
        storiesArcs: getIt<stories_arcs.StoriesArcsNavigator>(),
        storiesDetails: getIt<stories_details.StoriesDetailsNavigator>(),
        storiesList: getIt<stories_list.StoriesListNavigator>(),
        storiesSearch: getIt<stories_search.StoriesSearchNavigator>(),
      ),
    );
  }
}
