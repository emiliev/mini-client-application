// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:characters_appearances/characters_appearances.dart'
    as characters_appearances;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:locations_list/locations_list.dart' as locations_list;
import 'package:mc_di/mc_di.dart';
import 'package:mc_session/mc_session.dart';
import 'package:teams_builder/teams_builder.dart' as teams_builder;
import 'package:teams_list/teams_list.dart' as teams_list;
import 'package:universe_wiring/src/navigators/characters_appearances_navigator_impl.dart';
import 'package:universe_wiring/src/navigators/characters_powers_navigator_impl.dart';
import 'package:universe_wiring/src/navigators/characters_timeline_navigator_impl.dart';
import 'package:universe_wiring/src/navigators/locations_details_navigator_impl.dart';
import 'package:universe_wiring/src/navigators/locations_list_navigator_impl.dart';
import 'package:universe_wiring/src/navigators/teams_details_navigator_impl.dart';
import 'package:universe_wiring/src/navigators/teams_list_navigator_impl.dart';
import 'package:universe_wiring/src/navigators/teams_roster_navigator_impl.dart';
import 'package:universe_wiring/universe_wiring.dart';

/// Stands in for teams_builder's flow: one tap completes it.
class _FakeTeamsBuilder extends teams_builder.TeamsBuilderFlow {
  const _FakeTeamsBuilder({
    required super.navigator,
    required super.onComplete,
  });

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () =>
        onComplete(const teams_builder.TeamId('result-teams_builder')),
    child: const Text('complete teams_builder'),
  );
}

class _NavTeamsBuilder implements teams_builder.TeamsBuilderNavigator {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The group's targets with each result flow faked; nothing else is built.
class _Targets implements UniverseGeneratedRouteTargets {
  @override
  teams_builder.TeamsBuilderFlow teamsBuilder({
    required ValueChanged<String?> onComplete,
  }) => _FakeTeamsBuilder(
    navigator: _NavTeamsBuilder(),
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
    'the teams_builder route returns its flow\'s result to the caller (GeneratedFlows)',
    (tester) async {
      await resetDIContainer();
      addTearDown(resetDIContainer);
      await initializeDIContainer([
        McDIInitializer(
          (getIt, _) => getIt.registerSingleton<UniverseGeneratedRouteTargets>(
            _Targets(),
          ),
        ),
      ]);
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          ...universeGeneratedRoutes,
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final result = GeneratedFlows.teamsBuilder(router);
      await tester.pumpAndSettle();
      await tester.tap(find.text('complete teams_builder'));
      await tester.pumpAndSettle();
      expect(await result, 'result-teams_builder');
      expect(router.state.uri.path, '/', reason: 'the route popped itself');
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of characters_appearances\'s navigator pushes a route',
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
      final navigator = CharactersAppearancesNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openAppearance(const characters_appearances.AppearanceId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openAppearance'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of characters_powers\'s navigator pushes a route',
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
      final navigator = CharactersPowersNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of characters_timeline\'s navigator pushes a route',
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
      final navigator = CharactersTimelineNavigatorImpl(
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
    'T-0087-AC4 every intent of locations_details\'s navigator pushes a route',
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
      final navigator = LocationsDetailsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of locations_list\'s navigator pushes a route',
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
      final navigator = LocationsListNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openLocation(const locations_list.LocationId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.locationsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of teams_details\'s navigator pushes a route',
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
      final navigator = TeamsDetailsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of teams_list\'s navigator pushes a route',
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
      final navigator = TeamsListNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openTeam(const teams_list.TeamId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.teamsDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of teams_roster\'s navigator pushes a route',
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
      final navigator = TeamsRosterNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  test('every GeneratedLocations entry of the universe group equals its typed route', () {
    expect(
      GeneratedLocations.charactersAppearances,
      const CharactersAppearancesRoute().location,
    );
    expect(
      GeneratedLocations.charactersPowers(360008),
      const CharactersPowersRoute(id: 360008).location,
    );
    expect(
      GeneratedLocations.charactersTimeline(370000),
      const CharactersTimelineRoute(id: 370000).location,
    );
    expect(
      GeneratedLocations.locationsDetails(310026),
      const LocationsDetailsRoute(id: 310026).location,
    );
    expect(
      GeneratedLocations.locationsList,
      const LocationsListRoute().location,
    );
    expect(GeneratedLocations.teamsBuilder, const TeamsBuilderRoute().location);
    expect(
      GeneratedLocations.teamsDetails(300014),
      const TeamsDetailsRoute(id: 300014).location,
    );
    expect(GeneratedLocations.teamsList, const TeamsListRoute().location);
    expect(
      GeneratedLocations.teamsRoster(300051),
      const TeamsRosterRoute(id: 300051).location,
    );
  });

  test('every route of the universe group is named and absolute', () {
    final routes = universeGeneratedRoutes.whereType<GoRoute>().toList();
    expect(routes.map((r) => r.name).toList(), [
      'characters_appearances',
      'characters_powers',
      'characters_timeline',
      'locations_details',
      'locations_list',
      'teams_builder',
      'teams_details',
      'teams_list',
      'teams_roster',
    ]);
    expect(routes.every((r) => r.path.startsWith('/')), isTrue);
  });
}
