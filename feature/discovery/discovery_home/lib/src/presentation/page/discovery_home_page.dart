// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:discovery_home/src/presentation/bloc/events_bloc.dart';
import 'package:discovery_home/src/presentation/bloc/issues_bloc.dart';
import 'package:discovery_home/src/presentation/bloc/news_bloc.dart';
import 'package:discovery_home/src/presentation/widget/discovery_home_section.dart';
import 'package:discovery_home/src/presentation/widget/events_section.dart';
import 'package:discovery_home/src/presentation/widget/issues_section.dart';
import 'package:discovery_home/src/presentation/widget/news_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// Key of the page's scrolling body, for tests.
const discoveryHomeBodyKey = ValueKey<String>('discovery_home.body');

/// The discovery home page: provides one bloc per section and nothing
/// else (Tide). Each section has its own bloc, request and states, and the
/// visit's start reads every bloc and adds its `load`, so every section
/// loads in parallel (F-0040 fact 6). A visit starts when the page is
/// shown (F-0056 §1) and lasts as long as the page.
class DiscoveryHomePage extends StatefulWidget {
  const DiscoveryHomePage({super.key});

  @override
  State<DiscoveryHomePage> createState() => _DiscoveryHomePageState();
}

class _DiscoveryHomePageState extends State<DiscoveryHomePage> {
  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (c) => c.di<EventsBloc>()),
        BlocProvider(create: (c) => c.di<IssuesBloc>()),
        BlocProvider(create: (c) => c.di<NewsBloc>()),
      ],
      child: _DiscoveryHomeContent(),
    );
  }
}

class _DiscoveryHomeContent extends StatefulWidget {
  const _DiscoveryHomeContent();

  @override
  State<_DiscoveryHomeContent> createState() => _DiscoveryHomeContentState();
}

class _DiscoveryHomeContentState extends State<_DiscoveryHomeContent> {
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
    context.read<EventsBloc>().add(const EventsEvent.load());
    context.read<IssuesBloc>().add(const IssuesEvent.load());
    context.read<NewsBloc>().add(const NewsEvent.load());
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
      one((d) => context.read<EventsBloc>().add(EventsEvent.refresh(d))),
      one((d) => context.read<IssuesBloc>().add(IssuesEvent.refresh(d))),
      one((d) => context.read<NewsBloc>().add(NewsEvent.refresh(d))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryHomeL10n;
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.discoveryHomeTitle,
      ),
      body: CustomScrollView(
        key: discoveryHomeBodyKey,
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          CupertinoSliverRefreshControl(onRefresh: () => _refreshAll(context)),
          SliverPadding(
            padding: const EdgeInsets.only(bottom: McSpacing.xl),
            sliver: SliverList.list(
              children: [
                const EventsSection(),
                const IssuesSection(),
                const NewsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
