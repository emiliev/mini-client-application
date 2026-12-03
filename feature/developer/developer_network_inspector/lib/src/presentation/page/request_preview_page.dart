// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/domain/model/request.dart';
import 'package:developer_network_inspector/src/l10n/developer_network_inspector_l10n.dart';
import 'package:developer_network_inspector/src/presentation/bloc/request_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the request's name), for tests.
const requestPreviewTitleKey = ValueKey<String>(
  'developer_network_inspector.preview.title',
);

/// Key of the preview's request art, for tests.
const requestPreviewArtKey = ValueKey<String>(
  'developer_network_inspector.preview.art',
);

/// The in-flow preview of one request (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the request's id, so another request gets a new page
/// and blocs.
class RequestPreviewPage extends StatelessWidget {
  const RequestPreviewPage({required this.request, super.key});

  /// The flow state's selection.
  final Request request;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<RequestPreviewBloc>(parameter: request),
      child: const _RequestPreviewContent(),
    );
  }
}

class _RequestPreviewContent extends StatelessWidget {
  const _RequestPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = DeveloperNetworkInspectorL10n.of(context);
    return BlocBuilder<RequestPreviewBloc, Request>(
      builder: (context, request) => Scaffold(
        appBar: McAppBar(
          title: request.name,
          titleKey: requestPreviewTitleKey,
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
                    key: requestPreviewArtKey,
                    image: request.icon,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.developerNetworkInspectorPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<RequestPreviewBloc>().add(
                      const RequestPreviewEvent.openDetails(),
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
