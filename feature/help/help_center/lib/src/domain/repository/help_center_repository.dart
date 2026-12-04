import 'package:help_center/src/domain/api/help_center_api.dart';
import 'package:help_center/src/domain/model/topic.dart';
import 'package:help_center/src/domain/model/topic_facets.dart';
import 'package:help_center/src/domain/model/topic_mapper.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of matching topics as values, never exceptions. Stateless
/// (Tide): which query and facets are on screen live in the bloc.
@injectable
class HelpCenterRepository {
  const HelpCenterRepository(this._api);

  final HelpCenterApi _api;

  Future<Result<Page<Topic>, ApiFailure>> fetchPage(
    TopicsSearchQuery query,
  ) => apiCall(
    () async => (await _api.getPage(
      prefix: query.prefix,
      orderBy: query.facets.sort.wireName,
      offset: query.offset,
      limit: query.limit,
    )).toDomain(),
  );
}
