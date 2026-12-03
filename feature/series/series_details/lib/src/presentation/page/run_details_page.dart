import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:series_details/src/domain/model/run.dart';
import 'package:series_details/src/l10n/series_details_l10n.dart';
import 'package:series_details/src/presentation/bloc/run_details_bloc.dart';
import 'package:series_details/src/presentation/bloc/run_favourite_bloc.dart';
import 'package:series_details/src/presentation/widget/failure_message.dart';
import 'package:series_details/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const runDetailsBodyKey = ValueKey<String>('series_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class RunDetailsPage extends StatelessWidget {
  const RunDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<RunDetailsBloc>()),
        BlocProvider(create: (context) => context.di<RunFavouriteBloc>()),
      ],
      child: const _RunDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _RunDetailsPageContent extends StatelessWidget {
  const _RunDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SeriesDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<RunDetailsBloc, RunDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (run) => run.title,
            orElse: () => l10n.seriesDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.seriesDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.seriesDetailsNotFoundTitle,
            message: l10n.seriesDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.seriesDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<RunDetailsBloc>().add(
              const RunDetailsEvent.load(),
            ),
          ),
          success: (run) => _Sections(run: run),
        ),
      ),
    );
  }
}

/// The loaded run, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.run});

  final Run run;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: runDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
