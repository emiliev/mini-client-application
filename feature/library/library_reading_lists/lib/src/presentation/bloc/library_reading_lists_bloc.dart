// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:library_reading_lists/src/domain/model/shelf.dart';
import 'package:library_reading_lists/src/domain/model/shelves_query.dart';
import 'package:library_reading_lists/src/domain/repository/library_reading_lists_repository.dart';
import 'package:library_reading_lists/src/flow/library_reading_lists_flow_state.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'library_reading_lists_bloc.freezed.dart';
part 'library_reading_lists_event.dart';
part 'library_reading_lists_state.dart';

/// Shelves per request.
const int shelvesPageSize = 24;

/// The list page's bloc: pages of shelves through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class LibraryReadingListsBloc
    extends McBloc<LibraryReadingListsEvent, LibraryReadingListsState> {
  LibraryReadingListsBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const LibraryReadingListsState.loading(), monitoring: monitoring) {
    _paging = PagingController<Shelf>(
      fetcher: (request) => _repository.fetchPage(
        ShelvesQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: shelvesPageSize,
    );
    on<LibraryReadingListsEvent>(_onEvent);
    add(const LibraryReadingListsEvent.load());
  }

  final LibraryReadingListsRepository _repository;
  final FeatureFlowController<LibraryReadingListsFlowState> _flow;
  late final PagingController<Shelf> _paging;

  Future<void> _onEvent(
    LibraryReadingListsEvent event,
    Emitter<LibraryReadingListsState> emit,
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
      case _Preview(:final shelf):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: shelf));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static LibraryReadingListsState _toState(PagedState<Shelf> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          LibraryReadingListsState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const LibraryReadingListsState.loading(),
        _ => LibraryReadingListsState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}
