import 'package:discovery_home/src/domain/model/discovery_home.dart';
import 'package:discovery_home/src/domain/model/discovery_home_analytics.dart';
import 'package:discovery_home/src/presentation/bloc/events_bloc.dart';
import 'package:discovery_home/src/presentation/widget/discovery_home_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The events section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class EventsSection extends StatelessWidget {
  const EventsSection({super.key});

  static const _section = DiscoveryHomeSection.events;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryHomeL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return DiscoveryHomeSectionFrame(
      section: _section,
      title: l10n.discoveryHomeEvents,
      child: BlocBuilder<EventsBloc, EventsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.discoveryHomeSectionLoading(l10n.discoveryHomeEvents),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.discoveryHomeEventsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.discoveryHomeEventsError,
            error: error,
            onRetry: () =>
                context.read<EventsBloc>().add(const EventsEvent.retry()),
          ),
          ready: (events) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: events.length,
            itemBuilder: (context, i) => _EventCard(event: events[i]),
          ),
        ),
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event});

  final Event event;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('discovery_home.events.${event.id.value}'),
    title: event.name,
    image: event.banner,
    onTap: () => context.read<EventsBloc>().add(EventsEvent.open(event)),
  );
}
