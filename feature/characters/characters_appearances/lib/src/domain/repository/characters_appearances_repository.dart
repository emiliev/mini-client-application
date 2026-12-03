// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/api/characters_appearances_api.dart';
import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:characters_appearances/src/domain/model/appearance_mapper.dart';
import 'package:characters_appearances/src/domain/model/appearances_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of appearances as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class CharactersAppearancesRepository {
  const CharactersAppearancesRepository(this._api);

  final CharactersAppearancesApi _api;

  Future<Result<Page<Appearance>, ApiFailure>> fetchPage(AppearancesQuery q) =>
      apiCall(
        () async => (await _api.getAppearances(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
