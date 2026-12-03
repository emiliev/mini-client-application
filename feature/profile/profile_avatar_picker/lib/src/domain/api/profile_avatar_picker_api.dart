// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:profile_avatar_picker/src/domain/model/avatar_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'profile_avatar_picker_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`), with
/// the auth interceptor on it, so the favourite calls carry the bearer.
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class ProfileAvatarPickerApi {
  @factoryMethod
  factory ProfileAvatarPickerApi(Dio dio) = _ProfileAvatarPickerApi;

  /// The avatar in detail; `404` for an unknown id.
  @GET('v1/avatars/{id}')
  Future<AvatarDto> getAvatar(@Path('id') int id);

  /// `200` when the avatar is a favourite of the signed-in user, `404` when
  /// it is not. Needs the bearer.
  @GET('v1/me/favourites/avatar/{id}')
  Future<FavouriteDto> getFavourite(@Path('id') int id);

  /// Marks the avatar as a favourite (idempotent). Needs the bearer. Pass
  /// `authPinned(epoch)` as [extras] to send it only for that session.
  @PUT('v1/me/favourites/avatar/{id}')
  Future<FavouriteDto> putFavourite(
    @Path('id') int id, {
    @Extras() Map<String, dynamic> extras = const {},
  });

  /// Removes the avatar from the favourites (idempotent). Needs the bearer.
  /// Pass `authPinned(epoch)` as [extras] to send it only for that session.
  @DELETE('v1/me/favourites/avatar/{id}')
  Future<FavouriteDto> deleteFavourite(
    @Path('id') int id, {
    @Extras() Map<String, dynamic> extras = const {},
  });
}
