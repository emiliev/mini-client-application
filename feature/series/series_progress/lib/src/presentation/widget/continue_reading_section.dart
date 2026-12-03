import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:series_progress/src/domain/model/series_progress.dart';
import 'package:series_progress/src/domain/model/series_progress_analytics.dart';
import 'package:series_progress/src/presentation/bloc/continue_reading_bloc.dart';
import 'package:series_progress/src/presentation/widget/series_progress_section.dart';

/// The continueReading section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class ContinueReadingSection extends StatelessWidget {
  const ContinueReadingSection({super.key});

  static const _section = SeriesProgressSection.continueReading;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.seriesProgressL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return SeriesProgressSectionFrame(
      section: _section,
      title: l10n.seriesProgressContinueReading,
      child: BlocBuilder<ContinueReadingBloc, ContinueReadingState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.seriesProgressSectionLoading(
              l10n.seriesProgressContinueReading,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.seriesProgressContinueReadingEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.seriesProgressContinueReadingError,
            error: error,
            onRetry: () => context.read<ContinueReadingBloc>().add(
              const ContinueReadingEvent.retry(),
            ),
          ),
          ready: (continueReading) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: continueReading.length,
            itemBuilder: (context, i) => _IssueCard(issue: continueReading[i]),
          ),
        ),
      ),
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard({required this.issue});

  final Issue issue;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('series_progress.continueReading.${issue.id.value}'),
    title: issue.title,
    image: issue.cover,
    onTap: () => context.read<ContinueReadingBloc>().add(
      ContinueReadingEvent.open(issue),
    ),
  );
}
