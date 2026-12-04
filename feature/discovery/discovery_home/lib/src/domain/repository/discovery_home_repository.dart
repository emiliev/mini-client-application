import 'package:dio/dio.dart';
import 'package:discovery_home/src/domain/model/discovery_home.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// The sections as values, never exceptions: one method per section, each
/// its own request, so one failing never touches another. Stateless (Tide):
/// what the page shows lives in its blocs.
@injectable
class DiscoveryHomeRepository {
  const DiscoveryHomeRepository(this._dio);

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

  /// The events section: the first events of `GET /v1/events`.
  Future<Result<List<Event>, ApiFailure>> fetchEvents() =>
      _first('v1/events', Event.fromJson);

  /// The issues section: the first issues of `GET /v1/issues`.
  Future<Result<List<Issue>, ApiFailure>> fetchIssues() =>
      _first('v1/issues', Issue.fromJson);

  /// The news section: the first articles of `GET /v1/articles`.
  Future<Result<List<Article>, ApiFailure>> fetchNews() =>
      _first('v1/articles', Article.fromJson);
}
