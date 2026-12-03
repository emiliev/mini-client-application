// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/app_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';
import 'package:teams_builder/teams_builder.dart' as teams_builder;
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
