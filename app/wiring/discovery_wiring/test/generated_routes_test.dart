// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:discovery_explore/discovery_explore.dart' as discovery_explore;
import 'package:discovery_home/discovery_home.dart' as discovery_home;
import 'package:discovery_recommendations/discovery_recommendations.dart'
    as discovery_recommendations;
import 'package:discovery_trending/discovery_trending.dart'
    as discovery_trending;
import 'package:discovery_wiring/discovery_wiring.dart';
import 'package:discovery_wiring/src/navigators/discovery_explore_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/discovery_home_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/discovery_recommendations_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/discovery_trending_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/help_center_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/help_glossary_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/notifications_details_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/notifications_inbox_navigator_impl.dart';
import 'package:discovery_wiring/src/navigators/system_status_navigator_impl.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:help_center/help_center.dart' as help_center;
import 'package:help_contact/help_contact.dart' as help_contact;
import 'package:help_glossary/help_glossary.dart' as help_glossary;
import 'package:mc_di/mc_di.dart';
import 'package:mc_session/mc_session.dart';
import 'package:notifications_inbox/notifications_inbox.dart'
    as notifications_inbox;

/// Stands in for help_contact's flow: one tap completes it.
class _FakeHelpContact extends help_contact.HelpContactFlow {
  const _FakeHelpContact({required super.navigator, required super.onComplete});

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () =>
        onComplete(const help_contact.TicketId('result-help_contact')),
    child: const Text('complete help_contact'),
  );
}

class _NavHelpContact implements help_contact.HelpContactNavigator {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The group's targets with each result flow faked; nothing else is built.
class _Targets implements DiscoveryGeneratedRouteTargets {
  @override
  help_contact.HelpContactFlow helpContact({
    required ValueChanged<String?> onComplete,
  }) => _FakeHelpContact(
    navigator: _NavHelpContact(),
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
    'the help_contact route returns its flow\'s result to the caller (GeneratedFlows)',
    (tester) async {
      await resetDIContainer();
      addTearDown(resetDIContainer);
      await initializeDIContainer([
        McDIInitializer(
          (getIt, _) => getIt.registerSingleton<DiscoveryGeneratedRouteTargets>(
            _Targets(),
          ),
        ),
      ]);
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          ...discoveryGeneratedRoutes,
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final result = GeneratedFlows.helpContact(router);
      await tester.pumpAndSettle();
      await tester.tap(find.text('complete help_contact'));
      await tester.pumpAndSettle();
      expect(await result, 'result-help_contact');
      expect(router.state.uri.path, '/', reason: 'the route popped itself');
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of discovery_explore\'s navigator pushes a route',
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
      final navigator = DiscoveryExploreNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openTeam(const discovery_explore.TeamId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.teamsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openLocation(const discovery_explore.LocationId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.locationsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openCreator(const discovery_explore.CreatorId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.creatorsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of discovery_home\'s navigator pushes a route',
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
      final navigator = DiscoveryHomeNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openEvent(const discovery_home.EventId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.eventsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openIssue(const discovery_home.IssueId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.comicsCast(1));
      router.go('/');
      await tester.pumpAndSettle();
      navigator.openArticle(const discovery_home.ArticleId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.newsArticle(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of discovery_recommendations\'s navigator pushes a route',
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
      final navigator = DiscoveryRecommendationsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openRun(const discovery_recommendations.RunId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.seriesDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of discovery_trending\'s navigator pushes a route',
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
      final navigator = DiscoveryTrendingNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openIssue(const discovery_trending.IssueId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.comicsCast(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of help_center\'s navigator pushes a route',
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
      final navigator = HelpCenterNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openTopic(const help_center.TopicId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openTopic'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of help_glossary\'s navigator pushes a route',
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
      final navigator = HelpGlossaryNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openTerm(const help_glossary.TermId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openTerm'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of notifications_details\'s navigator pushes a route',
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
      final navigator = NotificationsDetailsNavigatorImpl(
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
    'T-0087-AC4 every intent of notifications_inbox\'s navigator pushes a route',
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
      final navigator = NotificationsInboxNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openAlert(const notifications_inbox.AlertId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.notificationsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of system_status\'s navigator pushes a route',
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
      final navigator = SystemStatusNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  test('every GeneratedLocations entry of the discovery group equals its typed route', () {
    expect(
      GeneratedLocations.discoveryExplore,
      const DiscoveryExploreRoute().location,
    );
    expect(
      GeneratedLocations.discoveryHome,
      const DiscoveryHomeRoute().location,
    );
    expect(
      GeneratedLocations.discoveryRecommendations,
      const DiscoveryRecommendationsRoute().location,
    );
    expect(
      GeneratedLocations.discoveryTrending,
      const DiscoveryTrendingRoute().location,
    );
    expect(GeneratedLocations.helpCenter(), const HelpCenterRoute().location);
    expect(
      GeneratedLocations.helpCenter('a & b'),
      const HelpCenterRoute(q: 'a & b').location,
    );
    expect(GeneratedLocations.helpContact, const HelpContactRoute().location);
    expect(GeneratedLocations.helpGlossary, const HelpGlossaryRoute().location);
    expect(
      GeneratedLocations.notificationsDetails(590023),
      const NotificationsDetailsRoute(id: 590023).location,
    );
    expect(
      GeneratedLocations.notificationsInbox,
      const NotificationsInboxRoute().location,
    );
    expect(
      GeneratedLocations.systemStatus(620019),
      const SystemStatusRoute(id: 620019).location,
    );
  });

  test('every route of the discovery group is named and absolute', () {
    final routes = discoveryGeneratedRoutes.whereType<GoRoute>().toList();
    expect(routes.map((r) => r.name).toList(), [
      'discovery_explore',
      'discovery_home',
      'discovery_recommendations',
      'discovery_trending',
      'help_center',
      'help_contact',
      'help_glossary',
      'notifications_details',
      'notifications_inbox',
      'system_status',
    ]);
    expect(routes.every((r) => r.path.startsWith('/')), isTrue);
  });
}
