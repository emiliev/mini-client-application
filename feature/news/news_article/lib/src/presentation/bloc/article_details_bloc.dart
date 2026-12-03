// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:news_article/src/domain/model/article.dart';
import 'package:news_article/src/domain/repository/news_article_repository.dart';
import 'package:news_article/src/flow/news_article_flow_state.dart';

part 'article_details_bloc.freezed.dart';
part 'article_details_event.dart';
part 'article_details_state.dart';

/// The details page's bloc: loads the article.
///
/// Pure Dart (R15): it imports `package:bloc` through `mc_bloc_kit`, never
/// Flutter, so every generator that reads it runs on analyzer summaries.
@injectable
final class ArticleDetailsBloc
    extends McBloc<ArticleDetailsEvent, ArticleDetailsState> {
  ArticleDetailsBloc(
    this._repository,
    this._flow,
    Monitoring monitoring,
  ) : super(const ArticleDetailsState.loading(), monitoring: monitoring) {
    on<ArticleDetailsEvent>(_onEvent);
    add(const ArticleDetailsEvent.load());
  }

  final NewsArticleRepository _repository;
  final FeatureFlowController<NewsArticleFlowState> _flow;

  /// True while a load is in flight: a second Retry tap does not start a
  /// second request.
  bool _loading = false;

  Future<void> _onEvent(
    ArticleDetailsEvent event,
    Emitter<ArticleDetailsState> emit,
  ) async {
    switch (event) {
      case _Load():
        if (_loading) {
          return;
        }
        _loading = true;
        try {
          emit(const ArticleDetailsState.loading());
          final result = await _repository.fetchArticle(_flow.state.articleId);
          emit(
            result.fold(
              ArticleDetailsState.success,
              (failure) => failure is ApiNotFound
                  ? const ArticleDetailsState.notFound()
                  : ArticleDetailsState.failure(failure),
            ),
          );
        } finally {
          _loading = false;
        }
    }
  }
}
