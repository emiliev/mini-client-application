// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:characters_appearances/src/l10n/characters_appearances_l10n.dart';
import 'package:characters_appearances/src/presentation/bloc/characters_appearances_bloc.dart';
import 'package:characters_appearances/src/presentation/widget/appearance_tile.dart';
import 'package:characters_appearances/src/presentation/widget/failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the appearances grid, for tests.
const appearancesGridKey = ValueKey<String>('characters_appearances.grid');

/// The list page: provides its bloc and nothing else (Tide).
class CharactersAppearancesPage extends StatelessWidget {
  const CharactersAppearancesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<CharactersAppearancesBloc>(),
      child: const _CharactersAppearancesPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _CharactersAppearancesPageContent extends StatelessWidget {
  const _CharactersAppearancesPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CharactersAppearancesL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<CharactersAppearancesBloc>();
    void retry() => bloc.add(const CharactersAppearancesEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.charactersAppearancesTitle,
      ),
      body: BlocBuilder<CharactersAppearancesBloc, CharactersAppearancesState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.charactersAppearancesLoading),
          failure: (error, _) => McErrorView(
            title: l10n.charactersAppearancesErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Appearance>(
            key: appearancesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, appearance, _) =>
                AppearanceTile(appearance: appearance),
            onLoadMore: () =>
                bloc.add(const CharactersAppearancesEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(CharactersAppearancesEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.charactersAppearancesEmptyTitle,
            emptyMessage: l10n.charactersAppearancesEmptyMessage,
            errorTitle: l10n.charactersAppearancesErrorTitle,
            footerErrorMessage: l10n.charactersAppearancesLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.charactersAppearancesLoading,
          ),
        ),
      ),
    );
  }
}
