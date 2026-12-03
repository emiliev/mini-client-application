// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:locations_list/src/domain/model/location.dart';
import 'package:locations_list/src/l10n/locations_list_l10n.dart';
import 'package:locations_list/src/presentation/bloc/locations_list_bloc.dart';
import 'package:locations_list/src/presentation/widget/failure_message.dart';
import 'package:locations_list/src/presentation/widget/location_tile.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the locations grid, for tests.
const locationsGridKey = ValueKey<String>('locations_list.grid');

/// The list page: provides its bloc and nothing else (Tide).
class LocationsListPage extends StatelessWidget {
  const LocationsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<LocationsListBloc>(),
      child: const _LocationsListPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _LocationsListPageContent extends StatelessWidget {
  const _LocationsListPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LocationsListL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<LocationsListBloc>();
    void retry() => bloc.add(const LocationsListEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.locationsListTitle,
      ),
      body: BlocBuilder<LocationsListBloc, LocationsListState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.locationsListLoading),
          failure: (error, _) => McErrorView(
            title: l10n.locationsListErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Location>(
            key: locationsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, location, _) =>
                LocationTile(location: location),
            onLoadMore: () => bloc.add(const LocationsListEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(LocationsListEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.locationsListEmptyTitle,
            emptyMessage: l10n.locationsListEmptyMessage,
            errorTitle: l10n.locationsListErrorTitle,
            footerErrorMessage: l10n.locationsListLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.locationsListLoading,
          ),
        ),
      ),
    );
  }
}
