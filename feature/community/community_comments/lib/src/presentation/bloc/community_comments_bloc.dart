// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:community_comments/src/domain/model/comment.dart';
import 'package:community_comments/src/domain/model/comments_query.dart';
import 'package:community_comments/src/domain/repository/community_comments_repository.dart';
import 'package:community_comments/src/flow/community_comments_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'community_comments_bloc.freezed.dart';
part 'community_comments_event.dart';
part 'community_comments_state.dart';

/// Comments per request.
const int commentsPageSize = 20;

/// The list page's bloc: pages of comments through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class CommunityCommentsBloc
    extends McBloc<CommunityCommentsEvent, CommunityCommentsState> {
  CommunityCommentsBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const CommunityCommentsState.loading(), monitoring: monitoring) {
    _paging = PagingController<Comment>(
      fetcher: (request) => _repository.fetchPage(
        CommentsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: commentsPageSize,
    );
    on<CommunityCommentsEvent>(_onEvent);
    add(const CommunityCommentsEvent.load());
  }

  final CommunityCommentsRepository _repository;
  final FeatureFlowController<CommunityCommentsFlowState> _flow;
  late final PagingController<Comment> _paging;

  Future<void> _onEvent(
    CommunityCommentsEvent event,
    Emitter<CommunityCommentsState> emit,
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
      case _Preview(:final comment):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: comment));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static CommunityCommentsState _toState(PagedState<Comment> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          CommunityCommentsState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const CommunityCommentsState.loading(),
        _ => CommunityCommentsState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}
