import 'package:characters_timeline/src/domain/model/moment.dart';
import 'package:characters_timeline/src/l10n/characters_timeline_l10n.dart';
import 'package:characters_timeline/src/presentation/bloc/moment_details_bloc.dart';
import 'package:characters_timeline/src/presentation/bloc/moment_favourite_bloc.dart';
import 'package:characters_timeline/src/presentation/widget/failure_message.dart';
import 'package:characters_timeline/src/presentation/widget/favourite_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the details page's scrolling body, for tests.
const momentDetailsBodyKey = ValueKey<String>('characters_timeline.body');

/// The details page: provides its blocs and nothing else (Tide).
class MomentDetailsPage extends StatelessWidget {
  const MomentDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<MomentDetailsBloc>()),
        BlocProvider(create: (context) => context.di<MomentFavouriteBloc>()),
      ],
      child: const _MomentDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _MomentDetailsPageContent extends StatelessWidget {
  const _MomentDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CharactersTimelineL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<MomentDetailsBloc, MomentDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (moment) => moment.name,
            orElse: () => l10n.charactersTimelineTitle,
          ),
        ),
        body: state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.charactersTimelineLoading),
          notFound: () => McEmptyView(
            title: l10n.charactersTimelineNotFoundTitle,
            message: l10n.charactersTimelineNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.charactersTimelineErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<MomentDetailsBloc>().add(
              const MomentDetailsEvent.load(),
            ),
          ),
          success: (moment) => _Sections(moment: moment),
        ),
      ),
    );
  }
}

/// The loaded moment, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.moment});

  final Moment moment;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: momentDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
