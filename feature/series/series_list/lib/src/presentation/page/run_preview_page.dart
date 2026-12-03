// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:series_list/src/domain/model/run.dart';
import 'package:series_list/src/l10n/series_list_l10n.dart';
import 'package:series_list/src/presentation/bloc/run_preview_bloc.dart';

/// Key of the preview's title (the run's title), for tests.
const runPreviewTitleKey = ValueKey<String>(
  'series_list.preview.title',
);

/// Key of the preview's run art, for tests.
const runPreviewArtKey = ValueKey<String>('series_list.preview.art');

/// The in-flow preview of one run (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the run's id, so another run gets a new page
/// and blocs.
class RunPreviewPage extends StatelessWidget {
  const RunPreviewPage({required this.run, super.key});

  /// The flow state's selection.
  final Run run;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<RunPreviewBloc>(parameter: run),
      child: const _RunPreviewContent(),
    );
  }
}

class _RunPreviewContent extends StatelessWidget {
  const _RunPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SeriesListL10n.of(context);
    return BlocBuilder<RunPreviewBloc, Run>(
      builder: (context, run) => Scaffold(
        appBar: McAppBar(
          title: run.title,
          titleKey: runPreviewTitleKey,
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
                    key: runPreviewArtKey,
                    image: run.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.seriesListPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<RunPreviewBloc>().add(
                      const RunPreviewEvent.openDetails(),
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
