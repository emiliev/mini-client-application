// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:library_reading_lists/src/domain/model/shelf_id.dart';

/// What library_reading_lists needs from outside.
abstract interface class LibraryReadingListsNavigator {
  /// Leaves the feature: open shelf.
  void openShelf(ShelfId id);
}
