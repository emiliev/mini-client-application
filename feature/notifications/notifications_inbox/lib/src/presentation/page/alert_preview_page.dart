// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:notifications_inbox/src/domain/model/alert.dart';
import 'package:notifications_inbox/src/l10n/notifications_inbox_l10n.dart';
import 'package:notifications_inbox/src/presentation/bloc/alert_preview_bloc.dart';

/// Key of the preview's title (the alert's headline), for tests.
const alertPreviewTitleKey = ValueKey<String>(
  'notifications_inbox.preview.title',
);

/// Key of the preview's alert art, for tests.
const alertPreviewArtKey = ValueKey<String>('notifications_inbox.preview.art');

/// The in-flow preview of one alert (a flow page, not a route): its art,
/// its headline and its actions, each of which leaves the feature. The
/// flow keys it by the alert's id, so another alert gets a new page
/// and blocs.
class AlertPreviewPage extends StatelessWidget {
  const AlertPreviewPage({required this.alert, super.key});

  /// The flow state's selection.
  final Alert alert;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<AlertPreviewBloc>(parameter: alert),
      child: const _AlertPreviewContent(),
    );
  }
}

class _AlertPreviewContent extends StatelessWidget {
  const _AlertPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = NotificationsInboxL10n.of(context);
    return BlocBuilder<AlertPreviewBloc, Alert>(
      builder: (context, alert) => Scaffold(
        appBar: McAppBar(
          title: alert.headline,
          titleKey: alertPreviewTitleKey,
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
                    key: alertPreviewArtKey,
                    image: alert.icon,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.notificationsInboxPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<AlertPreviewBloc>().add(
                      const AlertPreviewEvent.openDetails(),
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
