// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:offline_downloads/src/domain/model/download.dart';
import 'package:offline_downloads/src/l10n/offline_downloads_l10n.dart';
import 'package:offline_downloads/src/presentation/bloc/download_preview_bloc.dart';

/// Key of the preview's title (the download's title), for tests.
const downloadPreviewTitleKey = ValueKey<String>(
  'offline_downloads.preview.title',
);

/// Key of the preview's download art, for tests.
const downloadPreviewArtKey = ValueKey<String>('offline_downloads.preview.art');

/// The in-flow preview of one download (a flow page, not a route): its art,
/// its title and its actions, each of which leaves the feature. The
/// flow keys it by the download's id, so another download gets a new page
/// and blocs.
class DownloadPreviewPage extends StatelessWidget {
  const DownloadPreviewPage({required this.download, super.key});

  /// The flow state's selection.
  final Download download;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<DownloadPreviewBloc>(parameter: download),
      child: const _DownloadPreviewContent(),
    );
  }
}

class _DownloadPreviewContent extends StatelessWidget {
  const _DownloadPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = OfflineDownloadsL10n.of(context);
    return BlocBuilder<DownloadPreviewBloc, Download>(
      builder: (context, download) => Scaffold(
        appBar: McAppBar(
          title: download.title,
          titleKey: downloadPreviewTitleKey,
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
                    key: downloadPreviewArtKey,
                    image: download.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.offlineDownloadsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<DownloadPreviewBloc>().add(
                      const DownloadPreviewEvent.openDetails(),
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
