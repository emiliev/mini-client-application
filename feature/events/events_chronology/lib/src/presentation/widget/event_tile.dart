// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/domain/model/event.dart';
import 'package:events_chronology/src/presentation/bloc/events_chronology_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One event in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class EventTile extends StatelessWidget {
  const EventTile({required this.event, super.key});

  final Event event;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: event.name,
    image: event.banner,
    onTap: () => context.read<EventsChronologyBloc>().add(
      EventsChronologyEvent.preview(event),
    ),
  );
}
