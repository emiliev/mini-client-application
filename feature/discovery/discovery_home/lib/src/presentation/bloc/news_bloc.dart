// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:discovery_home/src/domain/model/discovery_home.dart';
import 'package:discovery_home/src/domain/model/discovery_home_analytics.dart';
import 'package:discovery_home/src/domain/repository/discovery_home_repository.dart';
import 'package:discovery_home/src/navigator/discovery_home_navigator.dart';
import 'package:discovery_home/src/presentation/bloc/discovery_home_section_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:mc_prelude/mc_prelude.dart';

part 'news_bloc.freezed.dart';
part 'news_event.dart';
part 'news_state.dart';

/// The news section: loads on its own, and hands a tapped article over.
@injectable
final class NewsBloc
    extends DiscoveryHomeSectionBloc<NewsEvent, NewsState, List<Article>> {
  NewsBloc(
    this._repository,
    this._navigator,
    AnalyticsTracker tracker,
    Monitoring monitoring,
  ) : super(
        const NewsState.loading(),
        monitoring: monitoring,
        tracker: tracker,
        section: DiscoveryHomeSection.news,
      ) {
    // Idle until the page is shown: the page adds `load` (a visit).
    on<NewsEvent>(_onEvent);
  }

  final DiscoveryHomeRepository _repository;
  final DiscoveryHomeNavigator _navigator;

  Future<void> _onEvent(NewsEvent event, Emitter<NewsState> emit) async {
    switch (event) {
      case _Load():
        await load(emit);
      case _Retry():
        if (state is _Failure) {
          await load(emit);
        }
      case _Refresh(:final done):
        await refresh(emit, done);
      case _Open(:final article):
        // mcgen:keep news.open
        if (startOpenGuard(article.id.value)) {
          tracker.itemTapped(
            section,
            DiscoveryHomeItemKind.article,
            '${article.id.value}',
          );
          _navigator.openArticle(article.id);
        }
      // mcgen:end news.open
    }
  }

  @override
  Future<Result<List<Article>, ApiFailure>> fetch() => _repository.fetchNews();

  @override
  bool isEmptyData(List<Article> data) => data.isEmpty;

  @override
  NewsState loadingState() => const NewsState.loading();

  @override
  NewsState readyState(List<Article> data) => NewsState.ready(data);

  @override
  NewsState emptyState() => const NewsState.empty();

  @override
  NewsState failureState(ApiFailure error) => NewsState.failure(error);
}
