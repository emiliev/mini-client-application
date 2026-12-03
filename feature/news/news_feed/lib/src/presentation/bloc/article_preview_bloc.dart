// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:news_feed/src/domain/model/article.dart';
import 'package:news_feed/src/navigator/news_feed_navigator.dart';

/// What the preview page asks for.
sealed class ArticlePreviewEvent {
  const ArticlePreviewEvent();

  /// "Open details": hand over to the app.
  const factory ArticlePreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends ArticlePreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the article the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class ArticlePreviewBloc extends McBloc<ArticlePreviewEvent, Article> {
  ArticlePreviewBloc(
    @factoryParam Article article,
    this._navigator,
    Monitoring monitoring,
  ) : super(article, monitoring: monitoring) {
    on<ArticlePreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openArticle(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final NewsFeedNavigator _navigator;
}
