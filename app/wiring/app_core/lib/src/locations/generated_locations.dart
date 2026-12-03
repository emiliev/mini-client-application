// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/src/router/flow_results.dart';
import 'package:go_router/go_router.dart';

/// Typed locations of the flows `mcgen wire` generated (plan 01 §4.2,
/// T-0074), for navigation across groups and for the catalogue. Each equals
/// its typed route's `location`, which the generated group's
/// `test/routes_test.dart` checks. The hand-written groups' locations are
/// `AppLocations`.
abstract final class GeneratedLocations {
  /// characters_appearances's flow, in universe_wiring.
  static const String charactersAppearances = '/characters-appearances';

  /// characters_powers's flow, in universe_wiring.
  static String charactersPowers(int id) => '/characters-powers/$id';

  /// characters_timeline's flow, in universe_wiring.
  static String charactersTimeline(int id) => '/characters-timeline/$id';

  /// locations_details's flow, in universe_wiring.
  static String locationsDetails(int id) => '/locations-details/$id';

  /// locations_list's flow, in universe_wiring.
  static const String locationsList = '/locations-list';

  /// teams_builder's flow, in universe_wiring.
  static const String teamsBuilder = '/me/teams-builder';

  /// teams_details's flow, in universe_wiring.
  static String teamsDetails(int id) => '/teams-details/$id';

  /// teams_list's flow, in universe_wiring.
  static const String teamsList = '/teams-list';

  /// teams_roster's flow, in universe_wiring.
  static String teamsRoster(int id) => '/teams-roster/$id';
}

/// The generated result routes (plan 01 §4.3), each pushed and awaited as
/// the hand-written groups' `AppFlows` helpers are (T-0079).
abstract final class GeneratedFlows {
  /// Opens teams_builder's flow and waits for its result (null when it
  /// ended without one).
  static Future<String?> teamsBuilder(GoRouter router) =>
      AppFlows.open<String>(router, GeneratedLocations.teamsBuilder);
}
