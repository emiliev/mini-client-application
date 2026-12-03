// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/src/domain/api/creators_list_api.dart';
import 'package:creators_list/src/domain/model/creator.dart';
import 'package:creators_list/src/domain/model/creator_mapper.dart';
import 'package:creators_list/src/domain/model/creators_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of creators as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class CreatorsListRepository {
  const CreatorsListRepository(this._api);

  final CreatorsListApi _api;

  Future<Result<Page<Creator>, ApiFailure>> fetchPage(CreatorsQuery q) =>
      apiCall(
        () async => (await _api.getCreators(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
