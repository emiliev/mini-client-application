import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:news_article/src/domain/model/article.dart';
import 'package:news_article/src/l10n/news_article_l10n.dart';
import 'package:news_article/src/presentation/bloc/article_details_bloc.dart';
import 'package:news_article/src/presentation/bloc/article_favourite_bloc.dart';
import 'package:news_article/src/presentation/widget/failure_message.dart';
import 'package:news_article/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const articleDetailsBodyKey = ValueKey<String>('news_article.body');

/// The details page: provides its blocs and nothing else (Tide).
class ArticleDetailsPage extends StatelessWidget {
  const ArticleDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<ArticleDetailsBloc>()),
        BlocProvider(create: (context) => context.di<ArticleFavouriteBloc>()),
      ],
      child: const _ArticleDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _ArticleDetailsPageContent extends StatelessWidget {
  const _ArticleDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = NewsArticleL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<ArticleDetailsBloc, ArticleDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (article) => article.headline,
            orElse: () => l10n.newsArticleTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.newsArticleLoading),
          notFound: () => McEmptyView(
            title: l10n.newsArticleNotFoundTitle,
            message: l10n.newsArticleNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.newsArticleErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<ArticleDetailsBloc>().add(
              const ArticleDetailsEvent.load(),
            ),
          ),
          success: (article) => _Sections(article: article),
        ),
      ),
    );
  }
}

/// The loaded article, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: articleDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
