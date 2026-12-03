// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:chronicle_wiring/src/navigators/events_chronology_navigator_impl.dart';
import 'package:chronicle_wiring/src/navigators/events_details_navigator_impl.dart';
import 'package:chronicle_wiring/src/navigators/events_list_navigator_impl.dart';
import 'package:chronicle_wiring/src/navigators/events_participants_navigator_impl.dart';
import 'package:chronicle_wiring/src/navigators/events_search_navigator_impl.dart';
import 'package:chronicle_wiring/src/navigators/news_article_navigator_impl.dart';
import 'package:chronicle_wiring/src/navigators/news_feed_navigator_impl.dart';
import 'package:chronicle_wiring/src/routes/chronicle_generated_routes.dart';
import 'package:events_chronology/events_chronology.dart' as events_chronology;
import 'package:events_list/events_list.dart' as events_list;
import 'package:events_search/events_search.dart' as events_search;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_session/mc_session.dart';
import 'package:news_feed/news_feed.dart' as news_feed;

/// Nobody is signed in: `requestSignIn` opens the sign-in screen.
class _SignedOut implements SessionReader {
  @override
  bool get isSignedIn => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets(
    'T-0087-AC4 every intent of events_chronology\'s navigator pushes a route',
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
      final navigator = EventsChronologyNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openEvent(const events_chronology.EventId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.eventsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of events_details\'s navigator pushes a route',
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
      final navigator = EventsDetailsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of events_list\'s navigator pushes a route',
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
      final navigator = EventsListNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openEvent(const events_list.EventId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.eventsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of events_participants\'s navigator pushes a route',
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
      final navigator = EventsParticipantsNavigatorImpl(
        routerRef,
        _SignedOut(),
      );
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of events_search\'s navigator pushes a route',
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
      final navigator = EventsSearchNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openEvent(const events_search.EventId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.eventsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of news_article\'s navigator pushes a route',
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
      final navigator = NewsArticleNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of news_feed\'s navigator pushes a route',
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
      final navigator = NewsFeedNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openArticle(const news_feed.ArticleId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.newsArticle(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  test('every GeneratedLocations entry of the chronicle group equals its typed route', () {
    expect(
      GeneratedLocations.eventsChronology,
      const EventsChronologyRoute().location,
    );
    expect(
      GeneratedLocations.eventsDetails(340006),
      const EventsDetailsRoute(id: 340006).location,
    );
    expect(GeneratedLocations.eventsList, const EventsListRoute().location);
    expect(
      GeneratedLocations.eventsParticipants(340039),
      const EventsParticipantsRoute(id: 340039).location,
    );
    expect(
      GeneratedLocations.eventsSearch(),
      const EventsSearchRoute().location,
    );
    expect(
      GeneratedLocations.eventsSearch('a & b'),
      const EventsSearchRoute(q: 'a & b').location,
    );
    expect(
      GeneratedLocations.newsArticle(450054),
      const NewsArticleRoute(id: 450054).location,
    );
    expect(GeneratedLocations.newsFeed, const NewsFeedRoute().location);
  });

  test('every route of the chronicle group is named and absolute', () {
    final routes = chronicleGeneratedRoutes.whereType<GoRoute>().toList();
    expect(routes.map((r) => r.name).toList(), [
      'events_chronology',
      'events_details',
      'events_list',
      'events_participants',
      'events_search',
      'news_article',
      'news_feed',
    ]);
    expect(routes.every((r) => r.path.startsWith('/')), isTrue);
  });
}
