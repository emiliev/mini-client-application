// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:stories_details/src/domain/model/story_dto.dart';

part 'stories_details_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`), with
/// the auth interceptor on it, so the favourite calls carry the bearer.
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class StoriesDetailsApi {
  @factoryMethod
  factory StoriesDetailsApi(Dio dio) = _StoriesDetailsApi;

  /// The story in detail; `404` for an unknown id.
  @GET('v1/stories/{id}')
  Future<StoryDto> getStory(@Path('id') int id);

  /// `200` when the story is a favourite of the signed-in user, `404` when it
  /// is not. Needs the bearer.
  @GET('v1/me/favourites/story/{id}')
  Future<FavouriteDto> getFavourite(@Path('id') int id);

  /// Marks the story as a favourite (idempotent). Needs the bearer. Pass
  /// `authPinned(epoch)` as [extras] to send it only for that session.
  @PUT('v1/me/favourites/story/{id}')
  Future<FavouriteDto> putFavourite(
    @Path('id') int id, {
    @Extras() Map<String, dynamic> extras = const {},
  });

  /// Removes the story from the favourites (idempotent). Needs the bearer.
  /// Pass `authPinned(epoch)` as [extras] to send it only for that session.
  @DELETE('v1/me/favourites/story/{id}')
  Future<FavouriteDto> deleteFavourite(
    @Path('id') int id, {
    @Extras() Map<String, dynamic> extras = const {},
  });
}
