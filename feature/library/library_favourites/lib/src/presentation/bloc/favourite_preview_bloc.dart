// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_favourites/src/domain/model/favourite.dart';
import 'package:library_favourites/src/navigator/library_favourites_navigator.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class FavouritePreviewEvent {
  const FavouritePreviewEvent();

  /// "Open details": hand over to the app.
  const factory FavouritePreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends FavouritePreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the favourite the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class FavouritePreviewBloc
    extends McBloc<FavouritePreviewEvent, Favourite> {
  FavouritePreviewBloc(
    @factoryParam Favourite favourite,
    this._navigator,
    Monitoring monitoring,
  ) : super(favourite, monitoring: monitoring) {
    on<FavouritePreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openFavourite(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final LibraryFavouritesNavigator _navigator;
}
