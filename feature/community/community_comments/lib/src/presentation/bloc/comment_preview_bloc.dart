// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment.dart';
import 'package:community_comments/src/navigator/community_comments_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class CommentPreviewEvent {
  const CommentPreviewEvent();

  /// "Open details": hand over to the app.
  const factory CommentPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends CommentPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the comment the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class CommentPreviewBloc extends McBloc<CommentPreviewEvent, Comment> {
  CommentPreviewBloc(
    @factoryParam Comment comment,
    this._navigator,
    Monitoring monitoring,
  ) : super(comment, monitoring: monitoring) {
    on<CommentPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openComment(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final CommunityCommentsNavigator _navigator;
}
