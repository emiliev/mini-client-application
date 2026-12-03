// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_history/src/domain/model/visit.dart';
import 'package:library_history/src/l10n/library_history_l10n.dart';
import 'package:library_history/src/presentation/bloc/visit_preview_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the visit's title), for tests.
const visitPreviewTitleKey = ValueKey<String>(
  'library_history.preview.title',
);

/// Key of the preview's visit art, for tests.
const visitPreviewArtKey = ValueKey<String>('library_history.preview.art');

/// The in-flow preview of one visit (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the visit's id, so another visit gets a new page
/// and blocs.
class VisitPreviewPage extends StatelessWidget {
  const VisitPreviewPage({required this.visit, super.key});

  /// The flow state's selection.
  final Visit visit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<VisitPreviewBloc>(parameter: visit),
      child: const _VisitPreviewContent(),
    );
  }
}

class _VisitPreviewContent extends StatelessWidget {
  const _VisitPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryHistoryL10n.of(context);
    return BlocBuilder<VisitPreviewBloc, Visit>(
      builder: (context, visit) => Scaffold(
        appBar: McAppBar(
          title: visit.title,
          titleKey: visitPreviewTitleKey,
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
                    key: visitPreviewArtKey,
                    image: visit.picture,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.libraryHistoryPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<VisitPreviewBloc>().add(
                      const VisitPreviewEvent.openDetails(),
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
