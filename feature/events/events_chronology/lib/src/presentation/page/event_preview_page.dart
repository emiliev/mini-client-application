// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/domain/model/event.dart';
import 'package:events_chronology/src/l10n/events_chronology_l10n.dart';
import 'package:events_chronology/src/presentation/bloc/event_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the event's name), for tests.
const eventPreviewTitleKey = ValueKey<String>(
  'events_chronology.preview.title',
);

/// Key of the preview's event art, for tests.
const eventPreviewArtKey = ValueKey<String>('events_chronology.preview.art');

/// The in-flow preview of one event (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the event's id, so another event gets a new page
/// and blocs.
class EventPreviewPage extends StatelessWidget {
  const EventPreviewPage({required this.event, super.key});

  /// The flow state's selection.
  final Event event;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<EventPreviewBloc>(parameter: event),
      child: const _EventPreviewContent(),
    );
  }
}

class _EventPreviewContent extends StatelessWidget {
  const _EventPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = EventsChronologyL10n.of(context);
    return BlocBuilder<EventPreviewBloc, Event>(
      builder: (context, event) => Scaffold(
        appBar: McAppBar(
          title: event.name,
          titleKey: eventPreviewTitleKey,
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
                    key: eventPreviewArtKey,
                    image: event.banner,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.eventsChronologyPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<EventPreviewBloc>().add(
                      const EventPreviewEvent.openDetails(),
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
