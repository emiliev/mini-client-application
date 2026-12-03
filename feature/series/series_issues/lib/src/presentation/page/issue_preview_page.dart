// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:series_issues/src/domain/model/issue.dart';
import 'package:series_issues/src/l10n/series_issues_l10n.dart';
import 'package:series_issues/src/presentation/bloc/issue_preview_bloc.dart';

/// Key of the preview's title (the issue's title), for tests.
const issuePreviewTitleKey = ValueKey<String>(
  'series_issues.preview.title',
);

/// Key of the preview's issue art, for tests.
const issuePreviewArtKey = ValueKey<String>('series_issues.preview.art');

/// The in-flow preview of one issue (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the issue's id, so another issue gets a new page
/// and blocs.
class IssuePreviewPage extends StatelessWidget {
  const IssuePreviewPage({required this.issue, super.key});

  /// The flow state's selection.
  final Issue issue;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<IssuePreviewBloc>(parameter: issue),
      child: const _IssuePreviewContent(),
    );
  }
}

class _IssuePreviewContent extends StatelessWidget {
  const _IssuePreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SeriesIssuesL10n.of(context);
    return BlocBuilder<IssuePreviewBloc, Issue>(
      builder: (context, issue) => Scaffold(
        appBar: McAppBar(
          title: issue.title,
          titleKey: issuePreviewTitleKey,
        ),
        body: ListView(
          padding: McInsets.vertical,
          children: [
            Padding(
              padding: McInsets.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  McImage(
                    key: issuePreviewArtKey,
                    image: issue.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.seriesIssuesPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<IssuePreviewBloc>().add(
                      const IssuePreviewEvent.openDetails(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
