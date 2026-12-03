// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:insights_reading_stats/src/presentation/bloc/collection_bloc.dart';
import 'package:insights_reading_stats/src/presentation/bloc/downloads_bloc.dart';
import 'package:insights_reading_stats/src/presentation/bloc/recent_bloc.dart';
import 'package:insights_reading_stats/src/presentation/widget/collection_section.dart';
import 'package:insights_reading_stats/src/presentation/widget/downloads_section.dart';
import 'package:insights_reading_stats/src/presentation/widget/insights_reading_stats_section.dart';
import 'package:insights_reading_stats/src/presentation/widget/recent_section.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// Key of the page's scrolling body, for tests.
const insightsReadingStatsBodyKey = ValueKey<String>(
  'insights_reading_stats.body',
);

/// The insights reading stats page: provides one bloc per section and nothing
/// else (Tide). Each section has its own bloc, request and states, and the
/// visit's start reads every bloc and adds its `load`, so every section
/// loads in parallel (F-0040 fact 6). A visit starts when the page is
/// shown (F-0056 §1) and lasts as long as the page.
class InsightsReadingStatsPage extends StatefulWidget {
  const InsightsReadingStatsPage({super.key});

  @override
  State<InsightsReadingStatsPage> createState() =>
      _InsightsReadingStatsPageState();
}

class _InsightsReadingStatsPageState extends State<InsightsReadingStatsPage> {
  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (c) => c.di<RecentBloc>()),
        BlocProvider(create: (c) => c.di<DownloadsBloc>()),
        BlocProvider(create: (c) => c.di<CollectionBloc>()),
      ],
      child: _InsightsReadingStatsContent(),
    );
  }
}

class _InsightsReadingStatsContent extends StatefulWidget {
  const _InsightsReadingStatsContent();

  @override
  State<_InsightsReadingStatsContent> createState() =>
      _InsightsReadingStatsContentState();
}

class _InsightsReadingStatsContentState
    extends State<_InsightsReadingStatsContent> {
  bool _started = false;

  /// Depends on the flow's scope, so it runs again when whether the flow is
  /// visible in the app changes (`FlowScope.outerIsCurrent`).
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final shown = FlowScope.maybeOf(context)?.outerIsCurrent ?? true;
    if (shown && !_started) {
      _started = true;
      _startAll(context);
    }
  }

  /// The visit starts: every section loads at once, each on its own.
  void _startAll(BuildContext context) {
    context.read<RecentBloc>().add(const RecentEvent.load());
    context.read<DownloadsBloc>().add(const DownloadsEvent.load());
    context.read<CollectionBloc>().add(const CollectionEvent.load());
  }

  /// Pull to refresh: every section reloads at once, each on its own; the
  /// control closes when all of them have their answers.
  Future<void> _refreshAll(BuildContext context) {
    Future<void> one(void Function(Completer<void> done) add) {
      final done = Completer<void>();
      add(done);
      return done.future;
    }

    return Future.wait([
      one((d) => context.read<RecentBloc>().add(RecentEvent.refresh(d))),
      one((d) => context.read<DownloadsBloc>().add(DownloadsEvent.refresh(d))),
      one(
        (d) => context.read<CollectionBloc>().add(CollectionEvent.refresh(d)),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.insightsReadingStatsL10n;
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.insightsReadingStatsTitle,
      ),
      body: CustomScrollView(
        key: insightsReadingStatsBodyKey,
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          CupertinoSliverRefreshControl(onRefresh: () => _refreshAll(context)),
          SliverPadding(
            padding: const EdgeInsets.only(bottom: McSpacing.xl),
            sliver: SliverList.list(
              children: [
                const RecentSection(),
                const DownloadsSection(),
                const CollectionSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
