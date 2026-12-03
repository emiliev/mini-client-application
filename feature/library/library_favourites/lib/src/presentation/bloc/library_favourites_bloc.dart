// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:library_favourites/src/domain/model/favourite.dart';
import 'package:library_favourites/src/domain/model/favourites_query.dart';
import 'package:library_favourites/src/domain/repository/library_favourites_repository.dart';
import 'package:library_favourites/src/flow/library_favourites_flow_state.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'library_favourites_bloc.freezed.dart';
part 'library_favourites_event.dart';
part 'library_favourites_state.dart';

/// Favourites per request.
const int favouritesPageSize = 20;

/// The list page's bloc: pages of favourites through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class LibraryFavouritesBloc
    extends McBloc<LibraryFavouritesEvent, LibraryFavouritesState> {
  LibraryFavouritesBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const LibraryFavouritesState.loading(), monitoring: monitoring) {
    _paging = PagingController<Favourite>(
      fetcher: (request) => _repository.fetchPage(
        FavouritesQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: favouritesPageSize,
    );
    on<LibraryFavouritesEvent>(_onEvent);
    add(const LibraryFavouritesEvent.load());
  }

  final LibraryFavouritesRepository _repository;
  final FeatureFlowController<LibraryFavouritesFlowState> _flow;
  late final PagingController<Favourite> _paging;

  Future<void> _onEvent(
    LibraryFavouritesEvent event,
    Emitter<LibraryFavouritesState> emit,
  ) async {
    switch (event) {
      case _Load():
        await _paging.loadFirst();
      case _LoadMore():
        await _paging.loadMore();
      case _Retry():
        await _paging.retry();
      case _Refresh(:final done):
        try {
          await _paging.refresh();
        } finally {
          done.complete();
        }
      case _Preview(:final favourite):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: favourite));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static LibraryFavouritesState _toState(PagedState<Favourite> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          LibraryFavouritesState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const LibraryFavouritesState.loading(),
        _ => LibraryFavouritesState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}
