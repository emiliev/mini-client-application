// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:series_progress/src/presentation/bloc/continue_reading_bloc.dart';
import 'package:series_progress/src/presentation/bloc/creators_bloc.dart';
import 'package:series_progress/src/presentation/bloc/following_bloc.dart';
import 'package:series_progress/src/presentation/widget/continue_reading_section.dart';
import 'package:series_progress/src/presentation/widget/creators_section.dart';
import 'package:series_progress/src/presentation/widget/following_section.dart';
import 'package:series_progress/src/presentation/widget/series_progress_section.dart';

/// Key of the page's scrolling body, for tests.
const seriesProgressBodyKey = ValueKey<String>('series_progress.body');

/// The series progress page: provides one bloc per section and nothing
/// else (Tide). Each section has its own bloc, request and states, and the
/// visit's start reads every bloc and adds its `load`, so every section
/// loads in parallel (F-0040 fact 6). A visit starts when the page is
/// shown (F-0056 §1) and lasts as long as the page.
class SeriesProgressPage extends StatefulWidget {
  const SeriesProgressPage({super.key});

  @override
  State<SeriesProgressPage> createState() => _SeriesProgressPageState();
}

class _SeriesProgressPageState extends State<SeriesProgressPage> {
  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (c) => c.di<ContinueReadingBloc>()),
        BlocProvider(create: (c) => c.di<FollowingBloc>()),
        BlocProvider(create: (c) => c.di<CreatorsBloc>()),
      ],
      child: _SeriesProgressContent(),
    );
  }
}

class _SeriesProgressContent extends StatefulWidget {
  const _SeriesProgressContent();

  @override
  State<_SeriesProgressContent> createState() => _SeriesProgressContentState();
}

class _SeriesProgressContentState extends State<_SeriesProgressContent> {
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
    context.read<ContinueReadingBloc>().add(const ContinueReadingEvent.load());
    context.read<FollowingBloc>().add(const FollowingEvent.load());
    context.read<CreatorsBloc>().add(const CreatorsEvent.load());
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
      one(
        (d) => context.read<ContinueReadingBloc>().add(
          ContinueReadingEvent.refresh(d),
        ),
      ),
      one((d) => context.read<FollowingBloc>().add(FollowingEvent.refresh(d))),
      one((d) => context.read<CreatorsBloc>().add(CreatorsEvent.refresh(d))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.seriesProgressL10n;
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.seriesProgressTitle,
      ),
      body: CustomScrollView(
        key: seriesProgressBodyKey,
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          CupertinoSliverRefreshControl(onRefresh: () => _refreshAll(context)),
          SliverPadding(
            padding: const EdgeInsets.only(bottom: McSpacing.xl),
            sliver: SliverList.list(
              children: [
                const ContinueReadingSection(),
                const FollowingSection(),
                const CreatorsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
