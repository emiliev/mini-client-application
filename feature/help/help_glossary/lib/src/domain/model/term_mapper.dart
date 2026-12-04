// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:help_glossary/src/domain/model/term.dart';
import 'package:help_glossary/src/domain/model/term_dto.dart';
import 'package:help_glossary/src/domain/model/term_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension TermDtoMapper on TermDto {
  Term toDomain() =>
      Term(id: TermId(id), term: term, picture: picture.toDomain());
}

extension TermPictureDtoMapper on TermPictureDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension TermPageMapper on ApiPage<TermDto> {
  Page<Term> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
