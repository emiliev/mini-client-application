import 'package:dio/dio.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// The sections as values, never exceptions: one method per section, each
/// its own request, so one failing never touches another. Stateless (Tide):
/// what the page shows lives in its blocs.
@injectable
class DiscoveryExploreRepository {
  const DiscoveryExploreRepository(this._dio);

  final Dio _dio;

  /// The first records of [path], mapped by [map].
  Future<Result<List<T>, ApiFailure>> _first<T>(
    String path,
    T Function(Map<String, dynamic> json) map,
  ) => apiCall(() async {
    final response = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: {'limit': 8},
    );
    return [
      for (final json in response.data!['results'] as List<dynamic>)
        map(json as Map<String, dynamic>),
    ];
  });

  /// The teams section: the first teams of `GET /v1/teams`.
  Future<Result<List<Team>, ApiFailure>> fetchTeams() =>
      _first('v1/teams', Team.fromJson);

  /// The locations section: the first locations of `GET /v1/locations`.
  Future<Result<List<Location>, ApiFailure>> fetchLocations() =>
      _first('v1/locations', Location.fromJson);

  /// The creators section: the first creators of `GET /v1/creators`.
  Future<Result<List<Creator>, ApiFailure>> fetchCreators() =>
      _first('v1/creators', Creator.fromJson);
}
