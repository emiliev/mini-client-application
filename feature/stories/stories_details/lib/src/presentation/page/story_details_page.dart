import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:stories_details/src/domain/model/story.dart';
import 'package:stories_details/src/l10n/stories_details_l10n.dart';
import 'package:stories_details/src/presentation/bloc/story_details_bloc.dart';
import 'package:stories_details/src/presentation/bloc/story_favourite_bloc.dart';
import 'package:stories_details/src/presentation/widget/failure_message.dart';
import 'package:stories_details/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const storyDetailsBodyKey = ValueKey<String>('stories_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class StoryDetailsPage extends StatelessWidget {
  const StoryDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<StoryDetailsBloc>()),
        BlocProvider(create: (context) => context.di<StoryFavouriteBloc>()),
      ],
      child: const _StoryDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _StoryDetailsPageContent extends StatelessWidget {
  const _StoryDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoriesDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<StoryDetailsBloc, StoryDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (story) => story.title,
            orElse: () => l10n.storiesDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.storiesDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.storiesDetailsNotFoundTitle,
            message: l10n.storiesDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.storiesDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<StoryDetailsBloc>().add(
              const StoryDetailsEvent.load(),
            ),
          ),
          success: (story) => _Sections(story: story),
        ),
      ),
    );
  }
}

/// The loaded story, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: storyDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
