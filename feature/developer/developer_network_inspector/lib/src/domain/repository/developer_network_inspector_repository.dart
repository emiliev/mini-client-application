// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/domain/api/developer_network_inspector_api.dart';
import 'package:developer_network_inspector/src/domain/model/request.dart';
import 'package:developer_network_inspector/src/domain/model/request_mapper.dart';
import 'package:developer_network_inspector/src/domain/model/requests_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of requests as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class DeveloperNetworkInspectorRepository {
  const DeveloperNetworkInspectorRepository(this._api);

  final DeveloperNetworkInspectorApi _api;

  Future<Result<Page<Request>, ApiFailure>> fetchPage(RequestsQuery q) =>
      apiCall(
        () async => (await _api.getRequests(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
