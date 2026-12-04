// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:help_glossary/src/domain/model/term_id.dart';
import 'package:mc_media/mc_media.dart';

part 'term.freezed.dart';

@freezed
abstract class Term with _$Term {
  const factory Term({
    required TermId id,
    required String term,
    required ApiImage picture,
  }) = _Term;
}
