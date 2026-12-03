// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:profile_overview/src/presentation/bloc/creators_bloc.dart';
import 'package:profile_overview/src/presentation/bloc/places_bloc.dart';
import 'package:profile_overview/src/presentation/bloc/teams_bloc.dart';
import 'package:profile_overview/src/presentation/widget/creators_section.dart';
import 'package:profile_overview/src/presentation/widget/places_section.dart';
import 'package:profile_overview/src/presentation/widget/profile_overview_section.dart';
import 'package:profile_overview/src/presentation/widget/teams_section.dart';

/// Key of the page's scrolling body, for tests.
const profileOverviewBodyKey = ValueKey<String>('profile_overview.body');

/// The profile overview page: provides one bloc per section and nothing
/// else (Tide). Each section has its own bloc, request and states, and the
/// visit's start reads every bloc and adds its `load`, so every section
/// loads in parallel (F-0040 fact 6). A visit starts when the page is
/// shown (F-0056 §1) and lasts as long as the page.
class ProfileOverviewPage extends StatefulWidget {
  const ProfileOverviewPage({super.key});

  @override
  State<ProfileOverviewPage> createState() => _ProfileOverviewPageState();
}

class _ProfileOverviewPageState extends State<ProfileOverviewPage> {
  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (c) => c.di<TeamsBloc>()),
        BlocProvider(create: (c) => c.di<PlacesBloc>()),
        BlocProvider(create: (c) => c.di<CreatorsBloc>()),
      ],
      child: _ProfileOverviewContent(),
    );
  }
}

class _ProfileOverviewContent extends StatefulWidget {
  const _ProfileOverviewContent();

  @override
  State<_ProfileOverviewContent> createState() =>
      _ProfileOverviewContentState();
}

class _ProfileOverviewContentState extends State<_ProfileOverviewContent> {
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
    context.read<PlacesBloc>().add(const PlacesEvent.load());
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
      one((d) => context.read<PlacesBloc>().add(PlacesEvent.refresh(d))),
      one((d) => context.read<CreatorsBloc>().add(CreatorsEvent.refresh(d))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.profileOverviewL10n;
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.profileOverviewTitle,
      ),
      body: CustomScrollView(
        key: profileOverviewBodyKey,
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
                const PlacesSection(),
                const CreatorsSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
