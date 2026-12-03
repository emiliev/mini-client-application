// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:locations_list/src/domain/api/locations_list_api.dart';
import 'package:locations_list/src/domain/model/location.dart';
import 'package:locations_list/src/domain/model/location_mapper.dart';
import 'package:locations_list/src/domain/model/locations_query.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of locations as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class LocationsListRepository {
  const LocationsListRepository(this._api);

  final LocationsListApi _api;

  Future<Result<Page<Location>, ApiFailure>> fetchPage(LocationsQuery q) =>
      apiCall(
        () async => (await _api.getLocations(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
