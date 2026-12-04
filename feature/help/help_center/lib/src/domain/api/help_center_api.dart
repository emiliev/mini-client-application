import 'package:dio/dio.dart';
import 'package:help_center/src/domain/model/topic_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'help_center_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class HelpCenterApi {
  @factoryMethod
  factory HelpCenterApi(Dio dio) = _HelpCenterApi;

  /// One page of the topics whose title starts with [prefix].
  @GET('v1/topics')
  Future<ApiPage<TopicDto>> getPage({
    @Query('titleStartsWith') required String prefix,
    @Query('orderBy') required String orderBy,
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
