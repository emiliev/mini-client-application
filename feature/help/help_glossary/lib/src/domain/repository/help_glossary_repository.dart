// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:help_glossary/src/domain/api/help_glossary_api.dart';
import 'package:help_glossary/src/domain/model/term.dart';
import 'package:help_glossary/src/domain/model/term_mapper.dart';
import 'package:help_glossary/src/domain/model/terms_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of terms as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class HelpGlossaryRepository {
  const HelpGlossaryRepository(this._api);

  final HelpGlossaryApi _api;

  Future<Result<Page<Term>, ApiFailure>> fetchPage(TermsQuery q) => apiCall(
    () async => (await _api.getTerms(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
