// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:comics_cast/comics_cast.dart' as comics_cast;
import 'package:comics_credits/comics_credits.dart' as comics_credits;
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
import 'package:flutter/foundation.dart';
import 'package:series_details/series_details.dart' as series_details;
import 'package:series_issues/series_issues.dart' as series_issues;
import 'package:series_list/series_list.dart' as series_list;
import 'package:series_progress/series_progress.dart' as series_progress;
import 'package:series_search/series_search.dart' as series_search;
import 'package:stories_arcs/stories_arcs.dart' as stories_arcs;
import 'package:stories_details/stories_details.dart' as stories_details;
import 'package:stories_list/stories_list.dart' as stories_list;
import 'package:stories_search/stories_search.dart' as stories_search;

/// What the publishing group's generated routes build (R15, T-0079): one
/// member per generated flow.
abstract interface class PublishingGeneratedRouteTargets {
  /// comics_cast: `/comics-cast/:id`.
  comics_cast.ComicsCastFlow comicsCast(int id);

  /// comics_credits: `/comics-credits/:id`.
  comics_credits.ComicsCreditsFlow comicsCredits(int id);

  /// comics_filter_picker: `/me/comics-filter-picker`.
  comics_filter_picker.ComicsFilterPickerFlow comicsFilterPicker({
    required ValueChanged<String?> onComplete,
  });

  /// comics_list: `/comics-list`.
  comics_list.ComicsListFlow comicsList();

  /// comics_release_calendar: `/comics-release-calendar`.
  comics_release_calendar.ComicsReleaseCalendarFlow comicsReleaseCalendar();

  /// comics_search: `/comics-search`.
  comics_search.ComicsSearchFlow comicsSearch({String? query});

  /// comics_variants: `/comics-variants/:id`.
  comics_variants.ComicsVariantsFlow comicsVariants(int id);

  /// creators_bibliography: `/creators-bibliography`.
  creators_bibliography.CreatorsBibliographyFlow creatorsBibliography();

  /// creators_details: `/creators-details/:id`.
  creators_details.CreatorsDetailsFlow creatorsDetails(int id);

  /// creators_list: `/creators-list`.
  creators_list.CreatorsListFlow creatorsList();

  /// creators_search: `/creators-search`.
  creators_search.CreatorsSearchFlow creatorsSearch({String? query});

  /// series_details: `/series-details/:id`.
  series_details.SeriesDetailsFlow seriesDetails(int id);

  /// series_issues: `/series-issues`.
  series_issues.SeriesIssuesFlow seriesIssues();

  /// series_list: `/series-list`.
  series_list.SeriesListFlow seriesList();

  /// series_progress: `/series-progress`.
  series_progress.SeriesProgressFlow seriesProgress();

  /// series_search: `/series-search`.
  series_search.SeriesSearchFlow seriesSearch({String? query});

  /// stories_arcs: `/stories-arcs`.
  stories_arcs.StoriesArcsFlow storiesArcs();

  /// stories_details: `/stories-details/:id`.
  stories_details.StoriesDetailsFlow storiesDetails(int id);

  /// stories_list: `/stories-list`.
  stories_list.StoriesListFlow storiesList();

  /// stories_search: `/stories-search`.
  stories_search.StoriesSearchFlow storiesSearch({String? query});
}

/// Builds each generated route's flow (unannotated: no generator reads it).
class PublishingGeneratedRouteTargetsImpl
    implements PublishingGeneratedRouteTargets {
  const PublishingGeneratedRouteTargetsImpl({
    required comics_cast.ComicsCastNavigator comicsCast,
    required comics_credits.ComicsCreditsNavigator comicsCredits,
    required comics_filter_picker.ComicsFilterPickerNavigator
    comicsFilterPicker,
    required comics_list.ComicsListNavigator comicsList,
    required comics_release_calendar.ComicsReleaseCalendarNavigator
    comicsReleaseCalendar,
    required comics_search.ComicsSearchNavigator comicsSearch,
    required comics_variants.ComicsVariantsNavigator comicsVariants,
    required creators_bibliography.CreatorsBibliographyNavigator
    creatorsBibliography,
    required creators_details.CreatorsDetailsNavigator creatorsDetails,
    required creators_list.CreatorsListNavigator creatorsList,
    required creators_search.CreatorsSearchNavigator creatorsSearch,
    required series_details.SeriesDetailsNavigator seriesDetails,
    required series_issues.SeriesIssuesNavigator seriesIssues,
    required series_list.SeriesListNavigator seriesList,
    required series_progress.SeriesProgressNavigator seriesProgress,
    required series_search.SeriesSearchNavigator seriesSearch,
    required stories_arcs.StoriesArcsNavigator storiesArcs,
    required stories_details.StoriesDetailsNavigator storiesDetails,
    required stories_list.StoriesListNavigator storiesList,
    required stories_search.StoriesSearchNavigator storiesSearch,
  }) : _comicsCast = comicsCast,
       _comicsCredits = comicsCredits,
       _comicsFilterPicker = comicsFilterPicker,
       _comicsList = comicsList,
       _comicsReleaseCalendar = comicsReleaseCalendar,
       _comicsSearch = comicsSearch,
       _comicsVariants = comicsVariants,
       _creatorsBibliography = creatorsBibliography,
       _creatorsDetails = creatorsDetails,
       _creatorsList = creatorsList,
       _creatorsSearch = creatorsSearch,
       _seriesDetails = seriesDetails,
       _seriesIssues = seriesIssues,
       _seriesList = seriesList,
       _seriesProgress = seriesProgress,
       _seriesSearch = seriesSearch,
       _storiesArcs = storiesArcs,
       _storiesDetails = storiesDetails,
       _storiesList = storiesList,
       _storiesSearch = storiesSearch;

  final comics_cast.ComicsCastNavigator _comicsCast;
  final comics_credits.ComicsCreditsNavigator _comicsCredits;
  final comics_filter_picker.ComicsFilterPickerNavigator _comicsFilterPicker;
  final comics_list.ComicsListNavigator _comicsList;
  final comics_release_calendar.ComicsReleaseCalendarNavigator
  _comicsReleaseCalendar;
  final comics_search.ComicsSearchNavigator _comicsSearch;
  final comics_variants.ComicsVariantsNavigator _comicsVariants;
  final creators_bibliography.CreatorsBibliographyNavigator
  _creatorsBibliography;
  final creators_details.CreatorsDetailsNavigator _creatorsDetails;
  final creators_list.CreatorsListNavigator _creatorsList;
  final creators_search.CreatorsSearchNavigator _creatorsSearch;
  final series_details.SeriesDetailsNavigator _seriesDetails;
  final series_issues.SeriesIssuesNavigator _seriesIssues;
  final series_list.SeriesListNavigator _seriesList;
  final series_progress.SeriesProgressNavigator _seriesProgress;
  final series_search.SeriesSearchNavigator _seriesSearch;
  final stories_arcs.StoriesArcsNavigator _storiesArcs;
  final stories_details.StoriesDetailsNavigator _storiesDetails;
  final stories_list.StoriesListNavigator _storiesList;
  final stories_search.StoriesSearchNavigator _storiesSearch;

  @override
  comics_cast.ComicsCastFlow comicsCast(int id) => comics_cast.ComicsCastFlow(
    navigator: _comicsCast,
    issueId: comics_cast.IssueId(id),
  );

  @override
  comics_credits.ComicsCreditsFlow comicsCredits(int id) =>
      comics_credits.ComicsCreditsFlow(
        navigator: _comicsCredits,
        issueId: comics_credits.IssueId(id),
      );

  @override
  comics_filter_picker.ComicsFilterPickerFlow comicsFilterPicker({
    required ValueChanged<String?> onComplete,
  }) => comics_filter_picker.ComicsFilterPickerFlow(
    navigator: _comicsFilterPicker,
    onComplete: (result) => onComplete(result?.value),
  );

  @override
  comics_list.ComicsListFlow comicsList() =>
      comics_list.ComicsListFlow(navigator: _comicsList);

  @override
  comics_release_calendar.ComicsReleaseCalendarFlow comicsReleaseCalendar() =>
      comics_release_calendar.ComicsReleaseCalendarFlow(
        navigator: _comicsReleaseCalendar,
      );

  @override
  comics_search.ComicsSearchFlow comicsSearch({String? query}) =>
      comics_search.ComicsSearchFlow(
        navigator: _comicsSearch,
        initialQuery: query,
      );

  @override
  comics_variants.ComicsVariantsFlow comicsVariants(int id) =>
      comics_variants.ComicsVariantsFlow(
        navigator: _comicsVariants,
        issueId: comics_variants.IssueId(id),
      );

  @override
  creators_bibliography.CreatorsBibliographyFlow creatorsBibliography() =>
      creators_bibliography.CreatorsBibliographyFlow(
        navigator: _creatorsBibliography,
      );

  @override
  creators_details.CreatorsDetailsFlow creatorsDetails(int id) =>
      creators_details.CreatorsDetailsFlow(
        navigator: _creatorsDetails,
        creatorId: creators_details.CreatorId(id),
      );

  @override
  creators_list.CreatorsListFlow creatorsList() =>
      creators_list.CreatorsListFlow(navigator: _creatorsList);

  @override
  creators_search.CreatorsSearchFlow creatorsSearch({String? query}) =>
      creators_search.CreatorsSearchFlow(
        navigator: _creatorsSearch,
        initialQuery: query,
      );

  @override
  series_details.SeriesDetailsFlow seriesDetails(int id) =>
      series_details.SeriesDetailsFlow(
        navigator: _seriesDetails,
        runId: series_details.RunId(id),
      );

  @override
  series_issues.SeriesIssuesFlow seriesIssues() =>
      series_issues.SeriesIssuesFlow(navigator: _seriesIssues);

  @override
  series_list.SeriesListFlow seriesList() =>
      series_list.SeriesListFlow(navigator: _seriesList);

  @override
  series_progress.SeriesProgressFlow seriesProgress() =>
      series_progress.SeriesProgressFlow(navigator: _seriesProgress);

  @override
  series_search.SeriesSearchFlow seriesSearch({String? query}) =>
      series_search.SeriesSearchFlow(
        navigator: _seriesSearch,
        initialQuery: query,
      );

  @override
  stories_arcs.StoriesArcsFlow storiesArcs() =>
      stories_arcs.StoriesArcsFlow(navigator: _storiesArcs);

  @override
  stories_details.StoriesDetailsFlow storiesDetails(int id) =>
      stories_details.StoriesDetailsFlow(
        navigator: _storiesDetails,
        storyId: stories_details.StoryId(id),
      );

  @override
  stories_list.StoriesListFlow storiesList() =>
      stories_list.StoriesListFlow(navigator: _storiesList);

  @override
  stories_search.StoriesSearchFlow storiesSearch({String? query}) =>
      stories_search.StoriesSearchFlow(
        navigator: _storiesSearch,
        initialQuery: query,
      );
}
