import 'package:comics_cast/src/domain/model/issue.dart';
import 'package:comics_cast/src/l10n/comics_cast_l10n.dart';
import 'package:comics_cast/src/presentation/bloc/issue_details_bloc.dart';
import 'package:comics_cast/src/presentation/bloc/issue_favourite_bloc.dart';
import 'package:comics_cast/src/presentation/widget/failure_message.dart';
import 'package:comics_cast/src/presentation/widget/favourite_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the details page's scrolling body, for tests.
const issueDetailsBodyKey = ValueKey<String>('comics_cast.body');

/// The details page: provides its blocs and nothing else (Tide).
class IssueDetailsPage extends StatelessWidget {
  const IssueDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<IssueDetailsBloc>()),
        BlocProvider(create: (context) => context.di<IssueFavouriteBloc>()),
      ],
      child: const _IssueDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _IssueDetailsPageContent extends StatelessWidget {
  const _IssueDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsCastL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<IssueDetailsBloc, IssueDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (issue) => issue.title,
            orElse: () => l10n.comicsCastTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.comicsCastLoading),
          notFound: () => McEmptyView(
            title: l10n.comicsCastNotFoundTitle,
            message: l10n.comicsCastNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.comicsCastErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<IssueDetailsBloc>().add(
              const IssueDetailsEvent.load(),
            ),
          ),
          success: (issue) => _Sections(issue: issue),
        ),
      ),
    );
  }
}

/// The loaded issue, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.issue});

  final Issue issue;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: issueDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
