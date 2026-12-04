// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:help_glossary/src/domain/model/term.dart';
import 'package:help_glossary/src/domain/model/terms_query.dart';
import 'package:help_glossary/src/domain/repository/help_glossary_repository.dart';
import 'package:help_glossary/src/flow/help_glossary_flow_state.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'help_glossary_bloc.freezed.dart';
part 'help_glossary_event.dart';
part 'help_glossary_state.dart';

/// Terms per request.
const int termsPageSize = 24;

/// The list page's bloc: pages of terms through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class HelpGlossaryBloc
    extends McBloc<HelpGlossaryEvent, HelpGlossaryState> {
  HelpGlossaryBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const HelpGlossaryState.loading(), monitoring: monitoring) {
    _paging = PagingController<Term>(
      fetcher: (request) => _repository.fetchPage(
        TermsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: termsPageSize,
    );
    on<HelpGlossaryEvent>(_onEvent);
    add(const HelpGlossaryEvent.load());
  }

  final HelpGlossaryRepository _repository;
  final FeatureFlowController<HelpGlossaryFlowState> _flow;
  late final PagingController<Term> _paging;

  Future<void> _onEvent(
    HelpGlossaryEvent event,
    Emitter<HelpGlossaryState> emit,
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
      case _Preview(:final term):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: term));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static HelpGlossaryState _toState(PagedState<Term> page) => switch (page) {
    PagedState(items: [], failure: final failure?) => HelpGlossaryState.failure(
      failure,
    ),
    PagedState(items: [], hasReachedEnd: false) =>
      const HelpGlossaryState.loading(),
    _ => HelpGlossaryState.success(page),
  };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}
