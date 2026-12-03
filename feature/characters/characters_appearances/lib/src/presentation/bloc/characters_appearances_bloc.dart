// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:characters_appearances/src/domain/model/appearances_query.dart';
import 'package:characters_appearances/src/domain/repository/characters_appearances_repository.dart';
import 'package:characters_appearances/src/flow/characters_appearances_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'characters_appearances_bloc.freezed.dart';
part 'characters_appearances_event.dart';
part 'characters_appearances_state.dart';

/// Appearances per request.
const int appearancesPageSize = 20;

/// The list page's bloc: pages of appearances through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class CharactersAppearancesBloc
    extends McBloc<CharactersAppearancesEvent, CharactersAppearancesState> {
  CharactersAppearancesBloc(this._repository, this._flow, Monitoring monitoring)
    : super(
        const CharactersAppearancesState.loading(),
        monitoring: monitoring,
      ) {
    _paging = PagingController<Appearance>(
      fetcher: (request) => _repository.fetchPage(
        AppearancesQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: appearancesPageSize,
    );
    on<CharactersAppearancesEvent>(_onEvent);
    add(const CharactersAppearancesEvent.load());
  }

  final CharactersAppearancesRepository _repository;
  final FeatureFlowController<CharactersAppearancesFlowState> _flow;
  late final PagingController<Appearance> _paging;

  Future<void> _onEvent(
    CharactersAppearancesEvent event,
    Emitter<CharactersAppearancesState> emit,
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
      case _Preview(:final appearance):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: appearance));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static CharactersAppearancesState _toState(PagedState<Appearance> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          CharactersAppearancesState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const CharactersAppearancesState.loading(),
        _ => CharactersAppearancesState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}
