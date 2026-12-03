import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:series_progress/src/domain/model/series_progress.dart';

/// The sections as values, never exceptions: one method per section, each
/// its own request, so one failing never touches another. Stateless (Tide):
/// what the page shows lives in its blocs.
@injectable
class SeriesProgressRepository {
  const SeriesProgressRepository(this._dio);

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

  /// The continueReading section: the first issues of `GET /v1/issues`.
  Future<Result<List<Issue>, ApiFailure>> fetchContinueReading() =>
      _first('v1/issues', Issue.fromJson);

  /// The following section: the first runs of `GET /v1/runs`.
  Future<Result<List<Run>, ApiFailure>> fetchFollowing() =>
      _first('v1/runs', Run.fromJson);

  /// The creators section: the first creators of `GET /v1/creators`.
  Future<Result<List<Creator>, ApiFailure>> fetchCreators() =>
      _first('v1/creators', Creator.fromJson);
}
