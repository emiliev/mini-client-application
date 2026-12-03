// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_collection_stats/src/presentation/bloc/favourites_bloc.dart';
import 'package:library_collection_stats/src/presentation/bloc/owned_bloc.dart';
import 'package:library_collection_stats/src/presentation/bloc/shelves_bloc.dart';
import 'package:library_collection_stats/src/presentation/widget/favourites_section.dart';
import 'package:library_collection_stats/src/presentation/widget/library_collection_stats_section.dart';
import 'package:library_collection_stats/src/presentation/widget/owned_section.dart';
import 'package:library_collection_stats/src/presentation/widget/shelves_section.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_ds_tokens/mc_ds_tokens.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// Key of the page's scrolling body, for tests.
const libraryCollectionStatsBodyKey = ValueKey<String>(
  'library_collection_stats.body',
);

/// The library collection stats page: provides one bloc per section and nothing
/// else (Tide). Each section has its own bloc, request and states, and the
/// visit's start reads every bloc and adds its `load`, so every section
/// loads in parallel (F-0040 fact 6). A visit starts when the page is
/// shown (F-0056 §1) and lasts as long as the page.
class LibraryCollectionStatsPage extends StatefulWidget {
  const LibraryCollectionStatsPage({super.key});

  @override
  State<LibraryCollectionStatsPage> createState() =>
      _LibraryCollectionStatsPageState();
}

class _LibraryCollectionStatsPageState
    extends State<LibraryCollectionStatsPage> {
  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (c) => c.di<OwnedBloc>()),
        BlocProvider(create: (c) => c.di<ShelvesBloc>()),
        BlocProvider(create: (c) => c.di<FavouritesBloc>()),
      ],
      child: _LibraryCollectionStatsContent(),
    );
  }
}

class _LibraryCollectionStatsContent extends StatefulWidget {
  const _LibraryCollectionStatsContent();

  @override
  State<_LibraryCollectionStatsContent> createState() =>
      _LibraryCollectionStatsContentState();
}

class _LibraryCollectionStatsContentState
    extends State<_LibraryCollectionStatsContent> {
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
    context.read<OwnedBloc>().add(const OwnedEvent.load());
    context.read<ShelvesBloc>().add(const ShelvesEvent.load());
    context.read<FavouritesBloc>().add(const FavouritesEvent.load());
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
      one((d) => context.read<OwnedBloc>().add(OwnedEvent.refresh(d))),
      one((d) => context.read<ShelvesBloc>().add(ShelvesEvent.refresh(d))),
      one(
        (d) => context.read<FavouritesBloc>().add(FavouritesEvent.refresh(d)),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.libraryCollectionStatsL10n;
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its
        // root page.
        leading: const McFlowBackButton(),
        title: l10n.libraryCollectionStatsTitle,
      ),
      body: CustomScrollView(
        key: libraryCollectionStatsBodyKey,
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: [
          CupertinoSliverRefreshControl(onRefresh: () => _refreshAll(context)),
          SliverPadding(
            padding: const EdgeInsets.only(bottom: McSpacing.xl),
            sliver: SliverList.list(
              children: [
                const OwnedSection(),
                const ShelvesSection(),
                const FavouritesSection(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
