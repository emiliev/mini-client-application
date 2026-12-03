// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:offline_downloads/src/di/di_initializer.dart';
import 'package:offline_downloads/src/di/flow_scope.dart';
import 'package:offline_downloads/src/flow/offline_downloads_flow_state.dart';
import 'package:offline_downloads/src/l10n/offline_downloads_l10n.dart';
import 'package:offline_downloads/src/navigator/offline_downloads_navigator.dart';
import 'package:offline_downloads/src/presentation/page/download_preview_page.dart';
import 'package:offline_downloads/src/presentation/page/offline_downloads_page.dart';

/// The feature's only entry point (R4): a paged grid of downloads whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class OfflineDownloadsFlow extends StatelessWidget {
  const OfflineDownloadsFlow({required this.navigator, super.key});

  final OfflineDownloadsNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<OfflineDownloadsFlowState>(
    flowInitializer: const OfflineDownloadsDIInitializer(),
    rootImports: offlineDownloadsRootImports,
    provide: (scope) =>
        scope.registerSingleton<OfflineDownloadsNavigator>(navigator),
    localizationsDelegates: const [OfflineDownloadsL10n.delegate],
    state: const OfflineDownloadsFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: OfflineDownloadsPage()),
      if (state.preview case final download?)
        McFlowPage(
          name: 'preview',
          arguments: download.id,
          child: DownloadPreviewPage(
            key: ValueKey(download.id),
            download: download,
          ),
        ),
    ],
  );
}
