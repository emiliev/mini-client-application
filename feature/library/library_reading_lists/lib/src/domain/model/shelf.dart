// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_reading_lists/src/domain/model/shelf_id.dart';
import 'package:mc_media/mc_media.dart';

part 'shelf.freezed.dart';

@freezed
abstract class Shelf with _$Shelf {
  const factory Shelf({
    required ShelfId id,
    required String name,
    required ApiImage cover,
  }) = _Shelf;
}
