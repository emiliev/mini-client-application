// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:events_chronology/src/domain/model/event.dart';
import 'package:events_chronology/src/l10n/events_chronology_l10n.dart';
import 'package:events_chronology/src/presentation/bloc/events_chronology_bloc.dart';
import 'package:events_chronology/src/presentation/widget/event_tile.dart';
import 'package:events_chronology/src/presentation/widget/failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the events grid, for tests.
const eventsGridKey = ValueKey<String>('events_chronology.grid');

/// The list page: provides its bloc and nothing else (Tide).
class EventsChronologyPage extends StatelessWidget {
  const EventsChronologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<EventsChronologyBloc>(),
      child: const _EventsChronologyPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _EventsChronologyPageContent extends StatelessWidget {
  const _EventsChronologyPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = EventsChronologyL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<EventsChronologyBloc>();
    void retry() => bloc.add(const EventsChronologyEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.eventsChronologyTitle,
      ),
      body: BlocBuilder<EventsChronologyBloc, EventsChronologyState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.eventsChronologyLoading),
          failure: (error, _) => McErrorView(
            title: l10n.eventsChronologyErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Event>(
            key: eventsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, event, _) => EventTile(event: event),
            onLoadMore: () => bloc.add(const EventsChronologyEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(EventsChronologyEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.eventsChronologyEmptyTitle,
            emptyMessage: l10n.eventsChronologyEmptyMessage,
            errorTitle: l10n.eventsChronologyErrorTitle,
            footerErrorMessage: l10n.eventsChronologyLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.eventsChronologyLoading,
          ),
        ),
      ),
    );
  }
}
