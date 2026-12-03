// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/model/release.dart';
import 'package:comics_release_calendar/src/l10n/comics_release_calendar_l10n.dart';
import 'package:comics_release_calendar/src/presentation/bloc/release_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the release's title), for tests.
const releasePreviewTitleKey = ValueKey<String>(
  'comics_release_calendar.preview.title',
);

/// Key of the preview's release art, for tests.
const releasePreviewArtKey = ValueKey<String>(
  'comics_release_calendar.preview.art',
);

/// The in-flow preview of one release (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the release's id, so another release gets a new page
/// and blocs.
class ReleasePreviewPage extends StatelessWidget {
  const ReleasePreviewPage({required this.release, super.key});

  /// The flow state's selection.
  final Release release;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<ReleasePreviewBloc>(parameter: release),
      child: const _ReleasePreviewContent(),
    );
  }
}

class _ReleasePreviewContent extends StatelessWidget {
  const _ReleasePreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsReleaseCalendarL10n.of(context);
    return BlocBuilder<ReleasePreviewBloc, Release>(
      builder: (context, release) => Scaffold(
        appBar: McAppBar(
          title: release.title,
          titleKey: releasePreviewTitleKey,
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
                    key: releasePreviewArtKey,
                    image: release.banner,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.comicsReleaseCalendarPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<ReleasePreviewBloc>().add(
                      const ReleasePreviewEvent.openDetails(),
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
