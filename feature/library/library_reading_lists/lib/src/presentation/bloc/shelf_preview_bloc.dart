// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_reading_lists/src/domain/model/shelf.dart';
import 'package:library_reading_lists/src/navigator/library_reading_lists_navigator.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class ShelfPreviewEvent {
  const ShelfPreviewEvent();

  /// "Open details": hand over to the app.
  const factory ShelfPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends ShelfPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the shelf the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class ShelfPreviewBloc extends McBloc<ShelfPreviewEvent, Shelf> {
  ShelfPreviewBloc(
    @factoryParam Shelf shelf,
    this._navigator,
    Monitoring monitoring,
  ) : super(shelf, monitoring: monitoring) {
    on<ShelfPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openShelf(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final LibraryReadingListsNavigator _navigator;
}
