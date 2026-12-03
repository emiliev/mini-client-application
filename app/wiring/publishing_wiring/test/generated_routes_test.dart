// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:comics_filter_picker/comics_filter_picker.dart'
    as comics_filter_picker;
import 'package:comics_list/comics_list.dart' as comics_list;
import 'package:comics_release_calendar/comics_release_calendar.dart'
    as comics_release_calendar;
import 'package:comics_search/comics_search.dart' as comics_search;
import 'package:creators_bibliography/creators_bibliography.dart'
    as creators_bibliography;
import 'package:creators_list/creators_list.dart' as creators_list;
import 'package:creators_search/creators_search.dart' as creators_search;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_session/mc_session.dart';
import 'package:publishing_wiring/publishing_wiring.dart';
import 'package:publishing_wiring/src/navigators/comics_cast_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/comics_credits_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/comics_list_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/comics_release_calendar_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/comics_search_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/comics_variants_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/creators_bibliography_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/creators_details_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/creators_list_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/creators_search_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/series_details_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/series_issues_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/series_list_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/series_progress_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/series_search_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/stories_arcs_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/stories_details_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/stories_list_navigator_impl.dart';
import 'package:publishing_wiring/src/navigators/stories_search_navigator_impl.dart';
import 'package:series_issues/series_issues.dart' as series_issues;
import 'package:series_list/series_list.dart' as series_list;
import 'package:series_progress/series_progress.dart' as series_progress;
import 'package:series_search/series_search.dart' as series_search;
import 'package:stories_arcs/stories_arcs.dart' as stories_arcs;
import 'package:stories_list/stories_list.dart' as stories_list;
import 'package:stories_search/stories_search.dart' as stories_search;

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

/// Nobody is signed in: `requestSignIn` opens the sign-in screen.
class _SignedOut implements SessionReader {
  @override
  bool get isSignedIn => false;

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

  testWidgets(
    'T-0087-AC4 every intent of comics_cast\'s navigator pushes a route',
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
      final navigator = ComicsCastNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of comics_credits\'s navigator pushes a route',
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
      final navigator = ComicsCreditsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of comics_list\'s navigator pushes a route',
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
      final navigator = ComicsListNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openIssue(const comics_list.IssueId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.comicsCast(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of comics_release_calendar\'s navigator pushes a route',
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
      final navigator = ComicsReleaseCalendarNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openRelease(const comics_release_calendar.ReleaseId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openRelease'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of comics_search\'s navigator pushes a route',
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
      final navigator = ComicsSearchNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openIssue(const comics_search.IssueId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.comicsCast(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of comics_variants\'s navigator pushes a route',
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
      final navigator = ComicsVariantsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of creators_bibliography\'s navigator pushes a route',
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
      final navigator = CreatorsBibliographyNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openIssue(const creators_bibliography.IssueId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.comicsCast(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of creators_details\'s navigator pushes a route',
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
      final navigator = CreatorsDetailsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of creators_list\'s navigator pushes a route',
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
      final navigator = CreatorsListNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openCreator(const creators_list.CreatorId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.creatorsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of creators_search\'s navigator pushes a route',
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
      final navigator = CreatorsSearchNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openCreator(const creators_search.CreatorId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.creatorsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of series_details\'s navigator pushes a route',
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
      final navigator = SeriesDetailsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of series_issues\'s navigator pushes a route',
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
      final navigator = SeriesIssuesNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openIssue(const series_issues.IssueId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.comicsCast(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of series_list\'s navigator pushes a route',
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
      final navigator = SeriesListNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openRun(const series_list.RunId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.seriesDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of series_progress\'s navigator pushes a route',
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
      final navigator = SeriesProgressNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openIssue(const series_progress.IssueId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.comicsCast(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openRun(const series_progress.RunId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.seriesDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openCreator(const series_progress.CreatorId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.creatorsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of series_search\'s navigator pushes a route',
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
      final navigator = SeriesSearchNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openRun(const series_search.RunId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.seriesDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of stories_arcs\'s navigator pushes a route',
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
      final navigator = StoriesArcsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openArc(const stories_arcs.ArcId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openArc'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of stories_details\'s navigator pushes a route',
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
      final navigator = StoriesDetailsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of stories_list\'s navigator pushes a route',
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
      final navigator = StoriesListNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openStory(const stories_list.StoryId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.storiesDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of stories_search\'s navigator pushes a route',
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
      final navigator = StoriesSearchNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openStory(const stories_search.StoryId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.storiesDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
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
