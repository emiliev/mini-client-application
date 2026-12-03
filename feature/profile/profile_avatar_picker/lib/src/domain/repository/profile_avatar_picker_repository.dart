// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_auth/mc_api_auth.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:profile_avatar_picker/src/domain/api/profile_avatar_picker_api.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_id.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_mapper.dart';

/// The avatar and its favourite flag as values, never exceptions. Stateless
/// (Tide): what the page shows lives in its blocs and the flow state.
@injectable
class ProfileAvatarPickerRepository {
  const ProfileAvatarPickerRepository(this._api);

  final ProfileAvatarPickerApi _api;

  /// The avatar in detail. An unknown avatar is [ApiNotFound].
  Future<Result<Avatar, ApiFailure>> fetchAvatar(AvatarId id) =>
      apiCall(() async => (await _api.getAvatar(id.value)).toDomain());

  /// Whether the signed-in user has the avatar among their favourites. The
  /// backend answers `404` for "not a favourite".
  Future<Result<bool, ApiFailure>> isFavourite(AvatarId id) => apiCall(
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
    AvatarId id, {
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
