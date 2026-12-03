import 'package:events_search/src/domain/model/event.dart';
import 'package:events_search/src/presentation/bloc/events_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_media/mc_media.dart';

/// A result's thumbnail, portrait (3:4).
const double eventResultArtWidth = 36;
const double eventResultArtHeight = 48;

/// The key of [event]'s row, for tests: `events_search.result.<id>`.
ValueKey<String> eventResultKey(Event event) =>
    ValueKey<String>('events_search.result.${event.id.value}');

/// One result: its art and its name. A tap hands it over to the app
/// (through the bloc).
class EventResultTile extends StatelessWidget {
  const EventResultTile({required this.event, super.key});

  final Event event;

  @override
  Widget build(BuildContext context) => ListTile(
    key: eventResultKey(event),
    leading: McImage(
      image: event.banner,
      variant: ImageVariant.portraitSmall,
      width: eventResultArtWidth,
      height: eventResultArtHeight,
    ),
    title: Text(event.name),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => context.read<EventsSearchBloc>().add(
      EventsSearchEvent.open(event.id),
    ),
  );
}
