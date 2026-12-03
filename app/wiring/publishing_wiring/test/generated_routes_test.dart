// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/app_core.dart';
import 'package:comics_filter_picker/comics_filter_picker.dart'
    as comics_filter_picker;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';
import 'package:publishing_wiring/publishing_wiring.dart';

/// Stands in for comics_filter_picker's flow: one tap completes it.
class _FakeComicsFilterPicker
    extends comics_filter_picker.ComicsFilterPickerFlow {
  const _FakeComicsFilterPicker({
    required super.navigator,
    required super.onComplete,
  });

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => onComplete(
      const comics_filter_picker.FilterId('result-comics_filter_picker'),
    ),
    child: const Text('complete comics_filter_picker'),
  );
}

class _NavComicsFilterPicker
    implements comics_filter_picker.ComicsFilterPickerNavigator {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The group's targets with each result flow faked; nothing else is built.
class _Targets implements PublishingGeneratedRouteTargets {
  @override
  comics_filter_picker.ComicsFilterPickerFlow comicsFilterPicker({
    required ValueChanged<String?> onComplete,
  }) => _FakeComicsFilterPicker(
    navigator: _NavComicsFilterPicker(),
    onComplete: (r) => onComplete(r?.value),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets(
    'the comics_filter_picker route returns its flow\'s result to the caller (GeneratedFlows)',
    (tester) async {
      await resetDIContainer();
      addTearDown(resetDIContainer);
      await initializeDIContainer([
        McDIInitializer(
          (getIt, _) => getIt
              .registerSingleton<PublishingGeneratedRouteTargets>(_Targets()),
        ),
      ]);
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          ...publishingGeneratedRoutes,
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final result = GeneratedFlows.comicsFilterPicker(router);
      await tester.pumpAndSettle();
      await tester.tap(find.text('complete comics_filter_picker'));
      await tester.pumpAndSettle();
      expect(await result, 'result-comics_filter_picker');
      expect(router.state.uri.path, '/', reason: 'the route popped itself');
    },
  );

  test('every GeneratedLocations entry of the publishing group equals its typed route', () {
    expect(
      GeneratedLocations.comicsCast(390008),
      const ComicsCastRoute(id: 390008).location,
    );
    expect(
      GeneratedLocations.comicsCredits(390037),
      const ComicsCreditsRoute(id: 390037).location,
    );
    expect(
      GeneratedLocations.comicsFilterPicker,
      const ComicsFilterPickerRoute().location,
    );
    expect(GeneratedLocations.comicsList, const ComicsListRoute().location);
    expect(
      GeneratedLocations.comicsReleaseCalendar,
      const ComicsReleaseCalendarRoute().location,
    );
    expect(
      GeneratedLocations.comicsSearch(),
      const ComicsSearchRoute().location,
    );
    expect(
      GeneratedLocations.comicsSearch('a & b'),
      const ComicsSearchRoute(q: 'a & b').location,
    );
    expect(
      GeneratedLocations.comicsVariants(390031),
      const ComicsVariantsRoute(id: 390031).location,
    );
    expect(
      GeneratedLocations.creatorsBibliography,
      const CreatorsBibliographyRoute().location,
    );
    expect(
      GeneratedLocations.creatorsDetails(320059),
      const CreatorsDetailsRoute(id: 320059).location,
    );
    expect(GeneratedLocations.creatorsList, const CreatorsListRoute().location);
    expect(
      GeneratedLocations.creatorsSearch(),
      const CreatorsSearchRoute().location,
    );
    expect(
      GeneratedLocations.creatorsSearch('a & b'),
      const CreatorsSearchRoute(q: 'a & b').location,
    );
    expect(
      GeneratedLocations.seriesDetails(420037),
      const SeriesDetailsRoute(id: 420037).location,
    );
    expect(GeneratedLocations.seriesIssues, const SeriesIssuesRoute().location);
    expect(GeneratedLocations.seriesList, const SeriesListRoute().location);
    expect(
      GeneratedLocations.seriesProgress,
      const SeriesProgressRoute().location,
    );
    expect(
      GeneratedLocations.seriesSearch(),
      const SeriesSearchRoute().location,
    );
    expect(
      GeneratedLocations.seriesSearch('a & b'),
      const SeriesSearchRoute(q: 'a & b').location,
    );
    expect(GeneratedLocations.storiesArcs, const StoriesArcsRoute().location);
    expect(
      GeneratedLocations.storiesDetails(430027),
      const StoriesDetailsRoute(id: 430027).location,
    );
    expect(GeneratedLocations.storiesList, const StoriesListRoute().location);
    expect(
      GeneratedLocations.storiesSearch(),
      const StoriesSearchRoute().location,
    );
    expect(
      GeneratedLocations.storiesSearch('a & b'),
      const StoriesSearchRoute(q: 'a & b').location,
    );
  });

  test('every route of the publishing group is named and absolute', () {
    final routes = publishingGeneratedRoutes.whereType<GoRoute>().toList();
    expect(routes.map((r) => r.name).toList(), [
      'comics_cast',
      'comics_credits',
      'comics_filter_picker',
      'comics_list',
      'comics_release_calendar',
      'comics_search',
      'comics_variants',
      'creators_bibliography',
      'creators_details',
      'creators_list',
      'creators_search',
      'series_details',
      'series_issues',
      'series_list',
      'series_progress',
      'series_search',
      'stories_arcs',
      'stories_details',
      'stories_list',
      'stories_search',
    ]);
    expect(routes.every((r) => r.path.startsWith('/')), isTrue);
  });
}
