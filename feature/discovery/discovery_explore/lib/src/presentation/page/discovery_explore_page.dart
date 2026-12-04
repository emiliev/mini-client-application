// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:discovery_explore/src/presentation/bloc/creators_bloc.dart';
import 'package:discovery_explore/src/presentation/bloc/locations_bloc.dart';
import 'package:discovery_explore/src/presentation/bloc/teams_bloc.dart';
import 'package:discovery_explore/src/presentation/widget/creators_section.dart';
import 'package:discovery_explore/src/presentation/widget/discovery_explore_section.dart';
import 'package:discovery_explore/src/presentation/widget/locations_section.dart';
import 'package:discovery_explore/src/presentation/widget/teams_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// Key of the page's scrolling body, for tests.
const discoveryExploreBodyKey = ValueKey<String>('discovery_explore.body');

/// The discovery explore page: provides one bloc per section and nothing
/// else (Tide). Each section has its own bloc, request and states, and the
/// visit's start reads every bloc and adds its `load`, so every section
/// loads in parallel (F-0040 fact 6). A visit starts when the page is
/// shown (F-0056 §1) and lasts as long as the page.
class DiscoveryExplorePage extends StatefulWidget {
  const DiscoveryExplorePage({super.key});

  @override
  State<DiscoveryExplorePage> createState() => _DiscoveryExplorePageState();
}

class _DiscoveryExplorePageState extends State<DiscoveryExplorePage> {
  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (c) => c.di<TeamsBloc>()),
        BlocProvider(create: (c) => c.di<LocationsBloc>()),
        BlocProvider(create: (c) => c.di<CreatorsBloc>()),
      ],
      child: _DiscoveryExploreContent(),
    );
  }
}

class _DiscoveryExploreContent extends StatefulWidget {
  const _DiscoveryExploreContent();

  @override
  State<_DiscoveryExploreContent> createState() =>
      _DiscoveryExploreContentState();
}

class _DiscoveryExploreContentState extends State<_DiscoveryExploreContent> {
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
    context.read<TeamsBloc>().add(const TeamsEvent.load());
    context.read<LocationsBloc>().add(const LocationsEvent.load());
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
      one((d) => context.read<TeamsBloc>().add(TeamsEvent.refresh(d))),
      one((d) => context.read<LocationsBloc>().add(LocationsEvent.refresh(d))),
      one((d) => context.read<CreatorsBloc>().add(CreatorsEvent.refresh(d))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryExploreL10n;
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.discoveryExploreTitle,
      ),
      body: CustomScrollView(
        key: discoveryExploreBodyKey,
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          CupertinoSliverRefreshControl(onRefresh: () => _refreshAll(context)),
          SliverPadding(
            padding: const EdgeInsets.only(bottom: McSpacing.xl),
            sliver: SliverList.list(
              children: [
                const TeamsSection(),
                const LocationsSection(),
                const CreatorsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
