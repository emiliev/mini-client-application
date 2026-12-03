// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_favourites/src/domain/model/favourite_id.dart';
import 'package:mc_media/mc_media.dart';

part 'favourite.freezed.dart';

@freezed
abstract class Favourite with _$Favourite {
  const factory Favourite({
    required FavouriteId id,
    required String title,
    required ApiImage cover,
  }) = _Favourite;
}
