import 'package:creators_details/src/domain/model/creator.dart';
import 'package:creators_details/src/l10n/creators_details_l10n.dart';
import 'package:creators_details/src/presentation/bloc/creator_details_bloc.dart';
import 'package:creators_details/src/presentation/bloc/creator_favourite_bloc.dart';
import 'package:creators_details/src/presentation/widget/failure_message.dart';
import 'package:creators_details/src/presentation/widget/favourite_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the details page's scrolling body, for tests.
const creatorDetailsBodyKey = ValueKey<String>('creators_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class CreatorDetailsPage extends StatelessWidget {
  const CreatorDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<CreatorDetailsBloc>()),
        BlocProvider(create: (context) => context.di<CreatorFavouriteBloc>()),
      ],
      child: const _CreatorDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _CreatorDetailsPageContent extends StatelessWidget {
  const _CreatorDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CreatorsDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<CreatorDetailsBloc, CreatorDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (creator) => creator.name,
            orElse: () => l10n.creatorsDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.creatorsDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.creatorsDetailsNotFoundTitle,
            message: l10n.creatorsDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.creatorsDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<CreatorDetailsBloc>().add(
              const CreatorDetailsEvent.load(),
            ),
          ),
          success: (creator) => _Sections(creator: creator),
        ),
      ),
    );
  }
}

/// The loaded creator, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.creator});

  final Creator creator;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: creatorDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
