// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_collections/src/domain/api/library_collections_api.dart';
import 'package:library_collections/src/domain/model/volume.dart';
import 'package:library_collections/src/domain/model/volume_mapper.dart';
import 'package:library_collections/src/domain/model/volumes_query.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of volumes as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class LibraryCollectionsRepository {
  const LibraryCollectionsRepository(this._api);

  final LibraryCollectionsApi _api;

  Future<Result<Page<Volume>, ApiFailure>> fetchPage(VolumesQuery q) => apiCall(
    () async => (await _api.getVolumes(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
