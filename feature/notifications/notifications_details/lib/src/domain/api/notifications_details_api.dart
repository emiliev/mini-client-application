// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:notifications_details/src/domain/model/alert_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'notifications_details_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`), with
/// the auth interceptor on it, so the favourite calls carry the bearer.
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class NotificationsDetailsApi {
  @factoryMethod
  factory NotificationsDetailsApi(Dio dio) = _NotificationsDetailsApi;

  /// The alert in detail; `404` for an unknown id.
  @GET('v1/alerts/{id}')
  Future<AlertDto> getAlert(@Path('id') int id);

  /// `200` when the alert is a favourite of the signed-in user, `404` when it
  /// is not. Needs the bearer.
  @GET('v1/me/favourites/alert/{id}')
  Future<FavouriteDto> getFavourite(@Path('id') int id);

  /// Marks the alert as a favourite (idempotent). Needs the bearer. Pass
  /// `authPinned(epoch)` as [extras] to send it only for that session.
  @PUT('v1/me/favourites/alert/{id}')
  Future<FavouriteDto> putFavourite(
    @Path('id') int id, {
    @Extras() Map<String, dynamic> extras = const {},
  });

  /// Removes the alert from the favourites (idempotent). Needs the bearer.
  /// Pass `authPinned(epoch)` as [extras] to send it only for that session.
  @DELETE('v1/me/favourites/alert/{id}')
  Future<FavouriteDto> deleteFavourite(
    @Path('id') int id, {
    @Extras() Map<String, dynamic> extras = const {},
  });
}
