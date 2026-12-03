// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:offline_downloads/src/domain/api/offline_downloads_api.dart';
import 'package:offline_downloads/src/domain/model/download.dart';
import 'package:offline_downloads/src/domain/model/download_mapper.dart';
import 'package:offline_downloads/src/domain/model/downloads_query.dart';

/// Pages of downloads as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class OfflineDownloadsRepository {
  const OfflineDownloadsRepository(this._api);

  final OfflineDownloadsApi _api;

  Future<Result<Page<Download>, ApiFailure>> fetchPage(DownloadsQuery q) =>
      apiCall(
        () async => (await _api.getDownloads(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
