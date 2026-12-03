// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:library_collection_stats/src/domain/model/favourite_id.dart';
import 'package:library_collection_stats/src/domain/model/shelf_id.dart';
import 'package:library_collection_stats/src/domain/model/volume_id.dart';

/// What library_collection_stats needs from outside: intents in the feature's own
/// language, never routes (plan 01 §4.1). Only blocs call it.
abstract interface class LibraryCollectionStatsNavigator {
  /// Leaves the feature: openVolume.
  void openVolume(VolumeId id);

  /// Leaves the feature: openShelf.
  void openShelf(ShelfId id);

  /// Leaves the feature: openFavourite.
  void openFavourite(FavouriteId id);
}
