// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:community_reviews/src/domain/model/review.dart';
import 'package:community_reviews/src/domain/model/reviews_query.dart';
import 'package:community_reviews/src/domain/repository/community_reviews_repository.dart';
import 'package:community_reviews/src/flow/community_reviews_flow_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_paging/mc_paging.dart';

part 'community_reviews_bloc.freezed.dart';
part 'community_reviews_event.dart';
part 'community_reviews_state.dart';

/// Reviews per request.
const int reviewsPageSize = 20;

/// The list page's bloc: pages of reviews through a [PagingController]
/// (load, load more, refresh, retry), and the tap that opens a preview, which
/// is flow state, not a route (plan 01 §4.1).
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class CommunityReviewsBloc
    extends McBloc<CommunityReviewsEvent, CommunityReviewsState> {
  CommunityReviewsBloc(this._repository, this._flow, Monitoring monitoring)
    : super(const CommunityReviewsState.loading(), monitoring: monitoring) {
    _paging = PagingController<Review>(
      fetcher: (request) => _repository.fetchPage(
        ReviewsQuery(
          offset: request.offset,
          limit: request.limit,
        ),
      ),
      // The controller reports outside any handler; an event brings each
      // state back into the bloc, so only a handler emits.
      onState: (page) => add(_PageChanged(page)),
      limit: reviewsPageSize,
    );
    on<CommunityReviewsEvent>(_onEvent);
    add(const CommunityReviewsEvent.load());
  }

  final CommunityReviewsRepository _repository;
  final FeatureFlowController<CommunityReviewsFlowState> _flow;
  late final PagingController<Review> _paging;

  Future<void> _onEvent(
    CommunityReviewsEvent event,
    Emitter<CommunityReviewsState> emit,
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
      case _Preview(:final review):
        // One preview at a time: a second tap while the first preview slides
        // in must not replace what the open preview shows and opens.
        if (_flow.state.preview == null) {
          _flow.update((s) => s.copyWith(preview: review));
        }
      case _PageChanged(:final page):
        emit(_toState(page));
    }
  }

  /// No items yet: a failure is the full-page error, anything else is still
  /// loading. With items, or at the end of an empty list, the grid shows the
  /// page (its footer carries a later page's failure).
  static CommunityReviewsState _toState(PagedState<Review> page) =>
      switch (page) {
        PagedState(items: [], failure: final failure?) =>
          CommunityReviewsState.failure(failure),
        PagedState(items: [], hasReachedEnd: false) =>
          const CommunityReviewsState.loading(),
        _ => CommunityReviewsState.success(page),
      };

  @override
  Future<void> close() {
    _paging.dispose();
    return super.close();
  }
}
