// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_auth/mc_api_auth.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:stories_details/src/domain/api/stories_details_api.dart';
import 'package:stories_details/src/domain/model/story.dart';
import 'package:stories_details/src/domain/model/story_id.dart';
import 'package:stories_details/src/domain/model/story_mapper.dart';

/// The story and its favourite flag as values, never exceptions. Stateless
/// (Tide): what the page shows lives in its blocs and the flow state.
@injectable
class StoriesDetailsRepository {
  const StoriesDetailsRepository(this._api);

  final StoriesDetailsApi _api;

  /// The story in detail. An unknown story is [ApiNotFound].
  Future<Result<Story, ApiFailure>> fetchStory(StoryId id) =>
      apiCall(() async => (await _api.getStory(id.value)).toDomain());

  /// Whether the signed-in user has the story among their favourites. The
  /// backend answers `404` for "not a favourite".
  Future<Result<bool, ApiFailure>> isFavourite(StoryId id) => apiCall(
    () async =>
        await _orNullWhenNotFound(
          () async => (await _api.getFavourite(id.value)).favourite,
        ) ??
        false,
  );

  /// Writes the flag and returns what the backend now holds. The request is
  /// pinned to the session [epoch] the caller's own check used (the session its
  /// shown state belongs to): if the session changed
  /// before it was sent, nothing is sent and the answer is
  /// [ApiUnauthorized] (T-0050), so a write never goes out under another
  /// user's bearer.
  Future<Result<bool, ApiFailure>> setFavourite(
    StoryId id, {
    required bool favourite,
    required int epoch,
  }) => apiCall(
    () async =>
        (favourite
                ? await _api.putFavourite(id.value, extras: authPinned(epoch))
                : await _api.deleteFavourite(
                    id.value,
                    extras: authPinned(epoch),
                  ))
            .favourite,
  );

  static Future<T?> _orNullWhenNotFound<T extends Object>(
    Future<T> Function() call,
  ) async {
    try {
      return await call();
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return null;
      }
      rethrow;
    }
  }
}
