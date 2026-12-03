import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:library_collection_stats/src/domain/model/library_collection_stats.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// The sections as values, never exceptions: one method per section, each
/// its own request, so one failing never touches another. Stateless (Tide):
/// what the page shows lives in its blocs.
@injectable
class LibraryCollectionStatsRepository {
  const LibraryCollectionStatsRepository(this._dio);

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

  /// The owned section: the first volumes of `GET /v1/volumes`.
  Future<Result<List<Volume>, ApiFailure>> fetchOwned() =>
      _first('v1/volumes', Volume.fromJson);

  /// The shelves section: the first shelves of `GET /v1/shelves`.
  Future<Result<List<Shelf>, ApiFailure>> fetchShelves() =>
      _first('v1/shelves', Shelf.fromJson);

  /// The favourites section: the first favourites of `GET /v1/favourites`.
  Future<Result<List<Favourite>, ApiFailure>> fetchFavourites() =>
      _first('v1/favourites', Favourite.fromJson);
}
